
#!/usr/bin/env bash
set -euo pipefail

# 1. Select the cross-compiler
export CROSS_COMPILE=aarch64-linux-gnu-

# 2. Clean previous build outputs
make clean

# 3. Build the application and shared library
make

# 4. Verify both output architectures
file hello libmessage.so

# 5. Inspect executable dependencies and runtime search path
aarch64-linux-gnu-readelf -d hello

# 6. Inspect the executable's print_message reference
aarch64-linux-gnu-readelf --dyn-syms -W hello | grep print_message

# 7. Inspect the shared library's symbols
aarch64-linux-gnu-readelf --dyn-syms -W libmessage.so | grep -E 'print_message|puts'

# 8. Inspect the shared library dependencies
aarch64-linux-gnu-readelf -d libmessage.so | grep NEEDED
