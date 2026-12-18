---
name: "First homology detects embedded circles"
kind: general
concerns: {properties: [t2, normal, dim-at-most-one, trivial-first-homology], spaces: [circle]}
status: lean
lean: TopologyByExample.PolishSpaces.no_circle_of_vanishing
---
## Statement

Let $X$ be a normal Hausdorff space of
[dimension at most one](../properties/dim-at-most-one.md). If
$H_1(X;R)=0$ for some nonzero commutative ring $R$, then $X$
contains no simple closed curve.

## Proof

For an embedding $e:S^1\to X$ the inverse on its image extends to a
map $r:X\to S^1$ by [circle extension](circle-extension-dimension-one.md).
The composite $r e$ induces the identity on $H_1(S^1;R)\cong R$,
which cannot factor through the zero module. $\blacksquare$
