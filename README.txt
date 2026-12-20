STUDENT MARKS MANAGEMENT SYSTEM - FIXED PROJECT

FILES
- main.asm: main program. Open/compile this file in EMU8086.
- data.inc, user_login.inc, menu.inc, records.inc, stats.inc: included source files.
- single_file.asm: standalone version containing the complete program.

HOW TO RUN IN EMU8086
1. Extract all files into the same folder.
2. Open main.asm in EMU8086 (do not open an .inc file by itself).
3. Make sure EMU8086 can locate its standard emu8086.inc library.
4. Click Compile, then Emulate.
5. Login password: 1234.
6. Menu: 1 = Add marks, 2 = View students, 3 = Statistics, 4 = Exit.

You can alternatively open single_file.asm. It does not need the project .inc files,
but it still requires the standard emu8086.inc library installed with EMU8086.

FIX APPLIED
- Preserved the total in the statistics routine before printing it, so the average
  calculation uses the actual total rather than a value potentially changed by print_num.
- Changed normal exit to DOS interrupt 21h / function 4Ch.
