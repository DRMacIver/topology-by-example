---
value: false
status: lean
lean: TopologyByExample.TwoHalfLineRemainders.not_zeroSetFSpace
---
The cozero set $U$ defining the mark gives two disjoint cozero sets
$U_0,U_1$ in $D$. For each, extend its defining function by zero on
the other summand. Both sets miss the marks, but $p_i\in\overline{U_i}$
for each $i$.

These sets therefore [remain cozero](../../theorems/ultrafilter-attachment-cozero-extension.md)
in $X$, where they [cannot be enlarged to disjoint zero sets](../../theorems/ultrafilter-attachment-not-zero-set-f-space.md).
Indeed, a zero set containing $U_i$ is closed and hence contains $p_i$.
As every continuous real function takes the same value at $p_i$ and
$r$, the zero set also contains $r$. $\blacksquare$
