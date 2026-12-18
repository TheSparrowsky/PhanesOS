# PhanesOS
PhanesOS is an experimental operating system built from scratch for x86_64 architecture.

The project is focused on exploring low-level programming, computer architecture, operating system internals, and hardware interaction withour relying on existing bootloaders.

# Project status
**Early development - experimental and educational**

PhanesOS currently operates in 16-bit Real Mode using a custom BIOS bootloader written in Assembly.

# Current Features
+ Custom 512-byte BIOS boot sector
+ CPU segment and stack initialization
+ BIOS-based text output
+ Basic keyboard input and character echo
+ BIOS disk sector reading using CHS addressing
+ Two-stage bootloader 
+ Loading and executing code from disk

# Technical overview
| Component | Technology |
| --- | --- |
| Target architecture | x86_64 |
| Boot mechanism | Legacy BIOS |
| Bootloader | NASM Assembly |
| Planned kernel language | C++ |
| Emulator | QEMU |
| Build system | Make |
| Development platform | macOS (planned win and linux) |

# Roadmap

- [x] - Custom boot sector  
- [x] - Basic text output  
- [x] - Keyboard input  
- [x] - Disk sector reading 
- [x] - Second stage bootloader  
- [ ] - BIOS memory map detection 
- [ ] - A20 line initialization  
- [ ] - Global Descriptor Table  
- [ ] - Protected Mode  
- [ ] - Paging  
- [ ] - 64-bit Long Mode  
- [ ] - C++ kernel entry point  
- [ ] - Interrupt handling  
- [ ] - Physical memory management  
- [ ] - Virtual memory management  
- [ ] - Basic hardware drivers  
- [ ] - Kernel shell  

# Building and running

## Requirements
+ NASM
+ QEMU
+ Make

On macOS:

``` 
$ brew install nasm qemu 
```

Build and run:

```  
$ make run 
```

# Disclaimer
PhanesOS is a personal research and educational project. It is not intended for production use or installation on physical hardware.
Running the system inside an emulator is recommended.

# License
This project is licensed under the MIT License.
