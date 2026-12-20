---
name: Density of R₁ spaces with finitely many orbits under the ccc
kind: implication
hypotheses: [r1, finitely-many-orbits, countable-pi-character, countable-chain-condition]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.OrbitIntersections.r1_ccc
---
## Statement

An [R₁](../properties/r1.md) space $X$ of
[countable $\pi$-character](../properties/countable-pi-character.md)
with [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md)
and the [countable chain condition](../properties/countable-chain-condition.md)
has [density at most $\mathfrak c$](../properties/density-at-most-c.md).

## Proof

Choose one representative from each class of topologically
indistinguishable points. They form a dense set $D$ since every open
set is a union of classes.

Fix a point $p$ of an orbit and list a local $\pi$-base $(B_n)$ at
$p$, repeating sets if necessary. For each $x\in D$ in the orbit take
a homeomorphism $f_x$ sending $p$ to $x$. If $x,y$ are distinct such
points, R₁ gives disjoint open neighbourhoods $U,V$ of $x,y$.
Some $B_n$ lies in $f_x^{-1}[U]\cap f_y^{-1}[V]$, so $f_x[B_n]$
and $f_y[B_n]$ are disjoint.

Thus the boxes $\prod_n f_x[B_n]$ are pairwise disjoint. The
[bound on disjoint boxes](ccc-boxes-finite-multiplicity.md) gives
at most $\mathfrak c$ representatives per orbit. Taking the finite
union gives the bound on $D$. $\blacksquare$
