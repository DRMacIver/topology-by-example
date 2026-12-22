---
name: Scott $d$-spaces are compactly generated
kind: implication
hypotheses: [d-space, scott]
conclusion: k2-space
status: lean
lean: TopologyByExample.compactlyGeneratedSpace_of_scott_dSpace
---
## Statement

Every [$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md) is
[compactly generated](../properties/k2-space.md) by maps from
compact Hausdorff spaces.

## Proof

Suppose $U\subseteq X$ has open preimage under every continuous map
to $X$ from a compact Hausdorff space. This applies in particular to
every continuous map from the Cantor cube $\{0,1\}^I$ with discrete factors, since
the cube is Hausdorff and [compact](tychonoff.md).

Any open neighbourhood of the all-ones point in the cube contains
a point with only finitely many ones. Indeed, a basic neighbourhood
specifies just finitely many coordinates. Thus $U$ passes the
[finite support test](scott-d-space-finite-support-test.md) and is
open. Taking complements gives the closed-set criterion.
$\blacksquare$
