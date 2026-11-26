SECTIONS {
    . = 0x8007F400;
    .text : { *(.text*) }
    .rodata : { *(.rodata*) }
    ASSERT(. <= 0x8007F700, "Enemy code overlaps audio helper")
    . = 0x8007F700;
    .audio : { *(.audio) }
    ASSERT(. <= 0x8007F740, "Sound hook overlaps music hook")
    . = 0x8007F740;
    .music : { *(.music) }
    ASSERT(. <= 0x8007F780, "Music hook overlaps Bond hook")
    . = 0x8007F780;
    .bond : { *(.bond) }
    ASSERT(. <= 0x8007F800, "Bond hook overlaps allocation helper")
    . = 0x8007F800;
    .bond_support : { *(.bond_support_hooks) *(.bond_support) }
    ASSERT(. <= 0x8007F940, "Bond support overlaps mission labels")
    /* Mission labels occupy F940..F9BF; the weapon table uses the free tail. */
    . = 0x8007F9C0;
    .weapon_table : { *(.weapon_table) }
    /DISCARD/ : { *(.reginfo) *(.MIPS.abiflags) *(.pdr) *(.comment) *(.gnu.attributes) }
    ASSERT(. <= 0x8007FA00, "Native payload exceeds loader size")
}
