---
value: true
status: lean
lean: TopologyByExample.OscillatingPairs.hereditarilyLindelof
---
Otherwise some subspace has an open cover with no countable
subcover. Recursively for $i<\omega_1$ take $x_i$ outside the
previously chosen members and choose a member containing it.
Shrink at $x_i$ to a basic cylinder fixing the entries of $x_i$
on a finite set $F_i$, intersected with the subspace.

The rows are distinct, so only countably many have indices below
any given bound. Apply the [pattern theorem](results/hitting.md)
with $w_i=x_i$. Some $x_t$ with $t>i$ belongs to the cylinder at
$x_i$, contradicting its choice. $\blacksquare$
