# CI failure log
```
THEOS=/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos
CODE_OF_CONDUCT.md
LICENSE.md
Prefix.pch
README.md
bin
docs
extras
include
lib
makefiles
mod
package.json
sdks
templates
toolchain
vendor
ObjectDump
ar
as
bitcode_strip
check_dylib
checksyms
clang
clang++
clang-13
clang-cache
clang-cl
clang-cpp
clangd
cmpdylib
codesign_allocate
ctf_insert
docc
dyldinfo
inout
install_name_tool
[0;36m==> [1;39mCleaning…[m
set -o pipefail; (rm -rf /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/swift)
set -o pipefail; (mkdir -p /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/swift /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/swift/markers)
[1;31m> [1;3;39mMaking all for tweak DingTalkPadSpoof…[m
make -f Makefile --no-keep-going COLOR=1 \
	internal-library-compile \
	_THEOS_CURRENT_TYPE=tweak THEOS_CURRENT_INSTANCE=DingTalkPadSpoof _THEOS_CURRENT_OPERATION=compile \
	THEOS_BUILD_DIR="." _THEOS_MAKE_PARALLEL=yes
make -f Makefile --no-print-directory --no-keep-going internal-tweak-compile _THEOS_CURRENT_TYPE="tweak" THEOS_CURRENT_INSTANCE="DingTalkPadSpoof" _THEOS_CURRENT_OPERATION="compile" THEOS_BUILD_DIR="." THEOS_CURRENT_ARCH="arm64"
make -f Makefile --no-print-directory --no-keep-going internal-tweak-compile _THEOS_CURRENT_TYPE="tweak" THEOS_CURRENT_INSTANCE="DingTalkPadSpoof" _THEOS_CURRENT_OPERATION="compile" THEOS_BUILD_DIR="." THEOS_CURRENT_ARCH="arm64e"
set -o pipefail; (mkdir -p /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/)
(printf "\e[0;3%im==> \e[1;39m%s…\e[m\n" 1 "Preprocessing Tweak.x"); set -o pipefail; (/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/bin/logos.pl -c warnings=error -c generator=MobileSubstrate    Tweak.x > /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/Tweak.x.m)
[0;31m==> [1;39mPreprocessing Tweak.x…[m
set -o pipefail; (mkdir -p /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/)
(printf "\e[0;3%im==> \e[1;39m%s…\e[m\n" 1 "Preprocessing Tweak.x"); set -o pipefail; (/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/bin/logos.pl -c warnings=error -c generator=MobileSubstrate    Tweak.x > /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/Tweak.x.m)
[0;31m==> [1;39mPreprocessing Tweak.x…[m
set -o pipefail; (mkdir -p /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/)
(printf "\e[0;3%im==> \e[1;39m%s…\e[m\n" 2 "Compiling Tweak.x (arm64)"); set -o pipefail; (/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/toolchain/linux/iphone/bin/clang -x objective-c -c -I"/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof" -I/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/include/iphone -I/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/include -I/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/vendor/include -I/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/include/_fallback -include /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/Prefix.pch -iquote /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof -MT /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/Tweak.x.37590b7a.o -MMD -MP -MF "/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/Tweak.x.37590b7a.Td" -fcolor-diagnostics -DTARGET_IPHONE=1 -Os -Wall -ggdb -Wno-unused-command-line-argument -Qunused-arguments -F/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/sdks/iPhoneOS16.5.sdk/System/Library/PrivateFrameworks -F/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/vendor/lib/iphone/rootless -F/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/lib/iphone/rootless -Werror -D THEOS_PACKAGE_INSTALL_PREFIX="\"/var/jb\""  -isysroot "/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/sdks/iPhoneOS16.5.sdk" -target arm64-apple-ios15.0  -resource-dir /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/toolchain/linux/iphone/bin/../lib/swift/clang  -fobjc-arc -Wno-everything   -DTHEOS_INSTANCE_NAME="\"DingTalkPadSpoof\"" -fmodules -fcxx-modules -fmodule-name=DingTalkPadSpoof -fbuild-session-file=/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/build_session -fmodules-prune-after=345600 -fmodules-prune-interval=86400 -fmodules-validate-once-per-build-session  -arch arm64      /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/Tweak.x.m -o /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/Tweak.x.37590b7a.o)
[0;32m==> [1;39mCompiling Tweak.x (arm64)…[m
[1mTweak.x:116:57: [0m[0;1;31merror: [0m[1mtoo few arguments to function call, expected 6, have 5[0m
    return orig_sysctl(name, oldp, oldlenp, newp, newlen);
[0;1;32m           ~~~~~~~~~~~                                  ^
[0m1 error generated.
make[3]: *** [/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/makefiles/instance/rules.mk:404: /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/Tweak.x.37590b7a.o] Error 1
rm /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/Tweak.x.m
make[2]: *** [/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/makefiles/instance/library.mk:52: /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/DingTalkPadSpoof.dylib] Error 2
make[2]: *** Waiting for unfinished jobs....
set -o pipefail; (mkdir -p /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/)
(printf "\e[0;3%im==> \e[1;39m%s…\e[m\n" 2 "Compiling Tweak.x (arm64e)"); set -o pipefail; (/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/toolchain/linux/iphone/bin/clang -x objective-c -c -I"/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof" -I/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/include/iphone -I/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/include -I/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/vendor/include -I/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/include/_fallback -include /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/Prefix.pch -iquote /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof -MT /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/Tweak.x.a955a311.o -MMD -MP -MF "/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/Tweak.x.a955a311.Td" -fcolor-diagnostics -DTARGET_IPHONE=1 -Os -Wall -ggdb -Wno-unused-command-line-argument -Qunused-arguments -F/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/sdks/iPhoneOS16.5.sdk/System/Library/PrivateFrameworks -F/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/vendor/lib/iphone/rootless -F/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/lib/iphone/rootless -Werror -D THEOS_PACKAGE_INSTALL_PREFIX="\"/var/jb\""  -isysroot "/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/sdks/iPhoneOS16.5.sdk" -target arm64e-apple-ios15.0  -resource-dir /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/toolchain/linux/iphone/bin/../lib/swift/clang  -fobjc-arc -Wno-everything   -DTHEOS_INSTANCE_NAME="\"DingTalkPadSpoof\"" -fmodules -fcxx-modules -fmodule-name=DingTalkPadSpoof -fbuild-session-file=/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/build_session -fmodules-prune-after=345600 -fmodules-prune-interval=86400 -fmodules-validate-once-per-build-session  -arch arm64e      /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/Tweak.x.m -o /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/Tweak.x.a955a311.o)
[0;32m==> [1;39mCompiling Tweak.x (arm64e)…[m
[1mTweak.x:116:57: [0m[0;1;31merror: [0m[1mtoo few arguments to function call, expected 6, have 5[0m
    return orig_sysctl(name, oldp, oldlenp, newp, newlen);
[0;1;32m           ~~~~~~~~~~~                                  ^
[0m1 error generated.
make[3]: *** [/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/makefiles/instance/rules.mk:404: /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/Tweak.x.a955a311.o] Error 1
rm /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/Tweak.x.m
make[2]: *** [/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/makefiles/instance/library.mk:52: /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/DingTalkPadSpoof.dylib] Error 2
make[1]: *** [/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/makefiles/instance/library.mk:37: internal-library-all_] Error 2
make: *** [/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/theos/makefiles/master/rules.mk:146: DingTalkPadSpoof.all.tweak.variables] Error 2
```
