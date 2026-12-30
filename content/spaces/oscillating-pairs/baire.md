---
value: false
status: lean
lean: TopologyByExample.OscillatingPairs.not_baire
---
Suppose $Y$ were Baire. For each $i<\omega_1$ fix a countably
infinite set $B_i$ of columns above $i$. Since this set is bounded,
the [initial segment result](results/patterns.md) shows that projection
onto these columns has countable image. Its fibres give a countable
closed cover of $Y$, so the union of their interiors is dense.

Removing the rows with index at most $i$ leaves a nonempty open set
since [countable sets are closed](countable-sets-closed.md).
In that open set choose $x_i$ in the interior of a fibre. Some
finite set $F_i$ of entries at $x_i$ thus determines every entry in $B_i$.

Apply [freedom in a new column](results/free.md) to this family.
For the resulting $i$, an entry in $B_i\setminus F_i$ can be changed
without altering any of the entries in $F_i$, a contradiction. $\blacksquare$
