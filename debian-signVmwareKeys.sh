#!/bin/bash

#Create this as a file in /etc/kernel/postinst.d "sign-vmware", permissions 755 root:root

KEY_DIR="/etc/vmware/keys"
PRIV_KEY="$KEY_DIR/vmware25h2.priv"
DER_KEY="$KEY_DIR/vmware25h2.der"
mkdir -p "$KEY_DIR"

# 2. Generate keys ONLY if they don't exist
if [ ! -f "$PRIV_KEY" ]; then
    echo "No signing keys found. Generating new ones..."
    openssl req -new -x509 -newkey rsa:2048 -keyout "$PRIV_KEY" \
        -outform DER -out "$DER_KEY" -nodes -days 36500 -subj "/CN=VMware/"
    
    echo "New key generated. You MUST reboot to enroll this via MOK Manager."
    mokutil --import "$DER_KEY"
else
    echo "Using existing keys at $KEY_DIR"
fi

# 3. Get the kernel version being installed (passed as $1 by the postinst hook)
# If $1 is empty (running manually), fallback to current running kernel
KVER="${1:-$(uname -r)}"
echo "Signing VMware modules for kernel: $KVER"

# 4. Sign the modules
# We use the absolute path to the sign-file script for the specific kernel
SIGN_SCRIPT="/usr/src/linux-headers-$KVER/scripts/sign-file"

if [ -f "$SIGN_SCRIPT" ]; then
    $SIGN_SCRIPT sha256 "$PRIV_KEY" "$DER_KEY" $(modinfo -n vmmon -k "$KVER")
    $SIGN_SCRIPT sha256 "$PRIV_KEY" "$DER_KEY" $(modinfo -n vmnet -k "$KVER")
    echo "VMware modules signed successfully."
else
    echo "Error: Could not find sign-file for kernel $KVER. Are headers installed?"
fi