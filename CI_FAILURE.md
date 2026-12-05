# CI failure log
```
set -o pipefail; (rm -rf /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/swift)
set -o pipefail; (mkdir -p /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/swift /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/swift/markers)
[1;31m> [1;3;39mMaking all for tweak DingTalkPadSpoof…[m
make[1]: Entering directory '/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof'
/usr/bin/bash: line 1: /home/runner/theos/toolchain/linux/iphone/bin/clang: No such file or directory
make[1]: Leaving directory '/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof'
make -f Makefile --no-keep-going COLOR=1 \
	internal-library-compile \
	_THEOS_CURRENT_TYPE=tweak THEOS_CURRENT_INSTANCE=DingTalkPadSpoof _THEOS_CURRENT_OPERATION=compile \
	THEOS_BUILD_DIR="." _THEOS_MAKE_PARALLEL=yes
make[2]: Entering directory '/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof'
/usr/bin/bash: line 1: /home/runner/theos/toolchain/linux/iphone/bin/clang: No such file or directory
make[2]: Leaving directory '/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof'
make -f Makefile --no-print-directory --no-keep-going internal-tweak-compile _THEOS_CURRENT_TYPE="tweak" THEOS_CURRENT_INSTANCE="DingTalkPadSpoof" _THEOS_CURRENT_OPERATION="compile" THEOS_BUILD_DIR="." THEOS_CURRENT_ARCH="arm64"
make -f Makefile --no-print-directory --no-keep-going internal-tweak-compile _THEOS_CURRENT_TYPE="tweak" THEOS_CURRENT_INSTANCE="DingTalkPadSpoof" _THEOS_CURRENT_OPERATION="compile" THEOS_BUILD_DIR="." THEOS_CURRENT_ARCH="arm64e"
/usr/bin/bash: line 1: /home/runner/theos/toolchain/linux/iphone/bin/clang: No such file or directory
/usr/bin/bash: line 1: /home/runner/theos/toolchain/linux/iphone/bin/clang: No such file or directory
set -o pipefail; (mkdir -p /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/)
(printf "\e[0;3%im==> \e[1;39m%s…\e[m\n" 1 "Preprocessing Tweak.x"); set -o pipefail; (/home/runner/theos/bin/logos.pl -c warnings=error -c generator=MobileSubstrate    Tweak.x > /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/Tweak.x.m)
[0;31m==> [1;39mPreprocessing Tweak.x…[m
set -o pipefail; (mkdir -p /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/)
(printf "\e[0;3%im==> \e[1;39m%s…\e[m\n" 2 "Compiling Tweak.x (arm64)"); set -o pipefail; (/home/runner/theos/toolchain/linux/iphone/bin/clang -x objective-c -c -I"/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof" -I/home/runner/theos/include/iphone -I/home/runner/theos/include -I/home/runner/theos/vendor/include -I/home/runner/theos/include/_fallback -include /home/runner/theos/Prefix.pch -iquote /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof -MT /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/Tweak.x.542baba8.o -MMD -MP -MF "/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/Tweak.x.542baba8.Td" -fcolor-diagnostics -DTARGET_IPHONE=1 -Os -Wall -ggdb -Wno-unused-command-line-argument -Qunused-arguments -F/home/runner/theos/sdks/iPhoneOS16.5.sdk/System/Library/PrivateFrameworks -F/home/runner/theos/vendor/lib/iphone/rootless -F/home/runner/theos/lib/iphone/rootless -Werror -D THEOS_PACKAGE_INSTALL_PREFIX="\"/var/jb\""  -isysroot "/home/runner/theos/sdks/iPhoneOS16.5.sdk" -target arm64-apple-ios15.0   -fobjc-arc -Wno-unused-function -Wno-deprecated-declarations   -DTHEOS_INSTANCE_NAME="\"DingTalkPadSpoof\"" -fmodules -fcxx-modules -fmodule-name=DingTalkPadSpoof -fbuild-session-file=/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/build_session -fmodules-prune-after=345600 -fmodules-prune-interval=86400 -fmodules-validate-once-per-build-session  -arch arm64      /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/Tweak.x.m -o /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/Tweak.x.542baba8.o)
[0;32m==> [1;39mCompiling Tweak.x (arm64)…[m
/usr/bin/bash: line 1: /home/runner/theos/toolchain/linux/iphone/bin/clang: No such file or directory
make[3]: *** [/home/runner/theos/makefiles/instance/rules.mk:404: /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/Tweak.x.542baba8.o] Error 127
rm /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/Tweak.x.m
make[2]: *** [/home/runner/theos/makefiles/instance/library.mk:52: /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64/DingTalkPadSpoof.dylib] Error 2
make[2]: *** Waiting for unfinished jobs....
set -o pipefail; (mkdir -p /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/)
(printf "\e[0;3%im==> \e[1;39m%s…\e[m\n" 1 "Preprocessing Tweak.x"); set -o pipefail; (/home/runner/theos/bin/logos.pl -c warnings=error -c generator=MobileSubstrate    Tweak.x > /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/Tweak.x.m)
[0;31m==> [1;39mPreprocessing Tweak.x…[m
set -o pipefail; (mkdir -p /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/)
(printf "\e[0;3%im==> \e[1;39m%s…\e[m\n" 2 "Compiling Tweak.x (arm64e)"); set -o pipefail; (/home/runner/theos/toolchain/linux/iphone/bin/clang -x objective-c -c -I"/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof" -I/home/runner/theos/include/iphone -I/home/runner/theos/include -I/home/runner/theos/vendor/include -I/home/runner/theos/include/_fallback -include /home/runner/theos/Prefix.pch -iquote /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof -MT /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/Tweak.x.ab23cf34.o -MMD -MP -MF "/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/Tweak.x.ab23cf34.Td" -fcolor-diagnostics -DTARGET_IPHONE=1 -Os -Wall -ggdb -Wno-unused-command-line-argument -Qunused-arguments -F/home/runner/theos/sdks/iPhoneOS16.5.sdk/System/Library/PrivateFrameworks -F/home/runner/theos/vendor/lib/iphone/rootless -F/home/runner/theos/lib/iphone/rootless -Werror -D THEOS_PACKAGE_INSTALL_PREFIX="\"/var/jb\""  -isysroot "/home/runner/theos/sdks/iPhoneOS16.5.sdk" -target arm64e-apple-ios15.0   -fobjc-arc -Wno-unused-function -Wno-deprecated-declarations   -DTHEOS_INSTANCE_NAME="\"DingTalkPadSpoof\"" -fmodules -fcxx-modules -fmodule-name=DingTalkPadSpoof -fbuild-session-file=/home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/build_session -fmodules-prune-after=345600 -fmodules-prune-interval=86400 -fmodules-validate-once-per-build-session  -arch arm64e      /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/Tweak.x.m -o /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/Tweak.x.ab23cf34.o)
[0;32m==> [1;39mCompiling Tweak.x (arm64e)…[m
/usr/bin/bash: line 1: /home/runner/theos/toolchain/linux/iphone/bin/clang: No such file or directory
make[3]: *** [/home/runner/theos/makefiles/instance/rules.mk:404: /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/Tweak.x.ab23cf34.o] Error 127
rm /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/Tweak.x.m
make[2]: *** [/home/runner/theos/makefiles/instance/library.mk:52: /home/runner/work/DingTalkPadSpoof/DingTalkPadSpoof/.theos/obj/arm64e/DingTalkPadSpoof.dylib] Error 2
make[1]: *** [/home/runner/theos/makefiles/instance/library.mk:37: internal-library-all_] Error 2
make: *** [/home/runner/theos/makefiles/master/rules.mk:146: DingTalkPadSpoof.all.tweak.variables] Error 2
```
