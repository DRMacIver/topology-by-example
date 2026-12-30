---
name: Splitting clopen sets to obtain a Cantor image
kind: general
concerns: {properties: [pseudocompact, connected]}
status: lean
lean: TopologyByExample.ClopenCantor.surjection
---
## Statement

Suppose a [pseudocompact](../properties/pseudocompact.md) space $X$ has a
nonempty clopen set $U$ containing no nonempty connected set clopen
in $X$. Then $X$ maps continuously onto the
[Cantor set](../spaces/cantor-set/index.md).

## Proof

Write $U_\varnothing=U$. At a finite binary string $s$, split
$U_s$ into disjoint nonempty relatively clopen sets $U_{s0}$ and
$U_{s1}$. They are clopen in $X$, so the hypothesis lets us continue.

Map each point of $U$ to its branch in $2^{\mathbb N}$, and points
outside $U$ to the constant zero branch. Inverse images of basic
cylinders are clopen. Each branch gives a decreasing sequence of
nonempty clopen sets. If their intersection were empty, the first
level at which a point leaves the sequence would define a continuous
unbounded real function on $X$. Pseudocompactness forbids this, so
every branch occurs. $\blacksquare$
