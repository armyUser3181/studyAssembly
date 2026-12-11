# studyAssembly


nasm -f elf64 hello.asm -o temp/hello.o && gcc -no-pie temp/hello.o -o temp/hello && clear && ./temp/hello

nasm -f elf64 freemode.asm -o temp/freemode.o && gcc -no-pie temp/freemode.o -o temp/freemode && clear && ./temp/freemode

어셈블러도 예쁜것 같아
