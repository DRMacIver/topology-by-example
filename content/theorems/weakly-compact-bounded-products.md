---
name: 'Arbitrary products of weakly compact-bounded spaces'
kind: general
concerns:
  properties: [weakly-compact-bounded]
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.pi
---
## Statement

Any product of [weakly compact-bounded](../properties/weakly-compact-bounded.md)
spaces is weakly compact-bounded.

## Proof

Inside each given nonempty open set in $\prod_{i\in I}X_i$ choose a
nonempty basic box. Only countably many coordinates are ever restricted.
List them and thin the sequence of boxes successively. At coordinate
$i$, choose a compact $K_i\subseteq X_i$ meeting the $i$th projection of
infinitely many remaining boxes. Retain just those boxes.

For infinitely many steps take the diagonal subsequence whose $n$th term
is the $n$th term of the $n$th retained sequence. This is eventually a
subsequence of each retained sequence. For finitely many steps use the
last subsequence, or the original if there are no restrictions. Adjoin
finitely many points to each $K_i$ so that it meets the $i$th projection
of every box in the resulting sequence. On each unrestricted coordinate
take any singleton. The product of the compact sets is compact and meets
every box of this subsequence. $\blacksquare$
