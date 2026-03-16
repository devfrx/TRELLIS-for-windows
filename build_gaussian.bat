@echo off
REM Build diff-gaussian-rasterization with proper environment
call "C:\Program Files (x86)\Microsoft Visual Studio\18\BuildTools\VC\Auxiliary\Build\vcvarsall.bat" amd64
set CUDA_HOME=C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA\v12.8
set TORCH_CUDA_ARCH_LIST=12.0
set PATH=C:\Users\Jays\Desktop\omnia\TRELLIS-for-windows\.venv\Scripts;%PATH%
set MAX_JOBS=2

echo.
echo === Environment ===
echo CUDA_HOME=%CUDA_HOME%
echo TORCH_CUDA_ARCH_LIST=%TORCH_CUDA_ARCH_LIST%
where cl.exe
where ninja.exe
where nvcc.exe
echo === Starting build ===
echo.

cd /d C:\Users\Jays\Desktop\omnia\TRELLIS-for-windows
C:\Users\Jays\.local\bin\uv.exe pip install "git+https://github.com/sdbds/diff-gaussian-rasterization.git" --python .venv\Scripts\python.exe --no-build-isolation -v 2>&1
