echo "NDK_PATH:"
echo $ANDROID_NDK

compileWithArch() {
	local APP_ABI=$1
	echo "Compile with ABI: $APP_ABI"

	rm -rf code/CMakeFiles
	rm -rf CMakeFiles
	rm -rf CMakeCache.txt
	rm *.o
	rm *.a

	rm bin/$APP_API/libassimp.so

	cmake 	-DASSIMP_BUILD_TESTS=OFF \
		-DANDROID_NATIVE_API_LEVEL=android-24 \
		-DANDROID_PLATFORM=android-24 \
		-DANDROID_TOOLCHAIN_NAME=$APP_ABI \
		-DANDROID_ABI=$APP_ABI \
		-DCMAKE_TOOLCHAIN_FILE=$ANDROID_NDK/build/cmake/android.toolchain.cmake CMakeLists.txt

	cmake --clean-first .
	cmake --build . -j8

	mkdir bin/$APP_ABI
	mv bin/libassimp.so bin/$APP_ABI/
}

compileWithArch x86
compileWithArch x86_64

# ARM 32-bit
compileWithArch armeabi-v7a

# ARM 64-bit
compileWithArch arm64-v8a


