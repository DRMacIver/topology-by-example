---
name: Squaring homeomorphisms is discontinuous in the compact-open topology
status: lean
lean: TopologyByExample.BranchHedgehog.square_failure
---
## Statement

Give the homeomorphism group of the
[hedgehog with branch-dependent neighbourhoods](../index.md) the
compact-open topology. The map $h\mapsto h\circ h$ is discontinuous
at the identity.

## Proof

Use the moving arms from the
[composition argument](compact-open-composition.md).
Take $h$ to cycle $A$ to $B$, $B$ to $C$ and $C$ to $A$,
preserving heights and fixing the other arms.

These cycles approach the identity. Indeed, with $K$ and
$U$ as in that argument, either $K$ misses the root and is
eventually fixed, or $A$ and $B$ both eventually lie in $U$.
In the latter case the part of $K$ sent to $C$ comes from
$B$ and so is sent into $U$ by the threshold calculation.

But $h\circ h$ sends the tip of $A$ to the tip of $C$. This
violates the same compact-open test on the convergent sequence
and its limit. $\blacksquare$
