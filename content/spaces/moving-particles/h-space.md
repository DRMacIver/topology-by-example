---
value: true
status: lean
lean: TopologyByExample.Particles.hSpace
---
Replace each position $p$ in the first configuration by $2p$, and
each position $q$ in the second by $2q+1$. Preserve the labels and
the live or frozen status. Take the union of the two resulting
configurations. Each replacement preserves distances, and positions
of opposite parity differ almost everywhere. Hence the union is a
configuration. The operation is continuous since [matchings](index.md)
in the two factors combine into a matching of the union, with the
larger of the two bounds.

Use the empty configuration as basepoint. Multiplication by it on
either side leaves just one of the two replacements. For each
replacement, restore the original positions on $[0,t)$ at time $t$.
At each time the same rule applies to all particles, preserving
compatibility. This gives a continuous homotopy to the identity.
Indeed, for configurations matched with bound $r$, the corresponding
positions at times $s$ and $t$ can differ only where the original
positions differed or between $s$ and $t$. The new bound is at most
$r+|s-t|$, and the label changes are unaltered. The empty configuration
is fixed throughout both homotopies. $\blacksquare$
