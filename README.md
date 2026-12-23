# PSAWK
simple PostScript interpreter in AWK!

<img width="546" height="432" alt="Screenshot 2026-12-23 at 2 02 45 PM" src="https://github.com/user-attachments/assets/f8290970-be7a-43dd-abdc-58f05fd9a1df" />

# QuickStart!

```
git clone git@github.com:darklife/psawk.git
cd psawk
./ps.awk test.ps
```
# How it works?

The general concept is around a stack (STK) and stack pointer (SP), but the special feature of PostScript is the concept of dictionary (DICT), which is specially interesting in AWK:

- /word value def in PostScript is basically DICT["word"] = "value"

So you can populate the dictionary both in AWK and PS, to run PS code later.

# Limitations

Of course, AWK is very limited so does not expect a full PS interpreter here! :)
