---
name: Scott $d$-spaces are pseudoradial
kind: implication
hypotheses: [d-space, scott]
conclusion: pseudoradial
status: lean
lean: TopologyByExample.pseudoradial_of_scott_dSpace
---
## Statement

Every [$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md) is
[pseudoradial](../properties/pseudoradial.md).

## Proof

Let $A$ be radially closed in $X$. For any continuous
$f:\{0,1\}^I\to X$ from a Cantor cube, $f^{-1}(A)$ is radially
closed since $f$ preserves limits of transfinite sequences.
Consequently, whenever $f^{-1}(A)$ contains every finite support,
it [contains the full support](cantor-cube-finite-support-radial-closure.md).
Here a support is the set of coordinates equal to $1$.

By contraposition, $X\setminus A$ passes the
[finite support test](scott-d-space-finite-support-test.md).
Hence $X\setminus A$ is open and $A$ is closed. $\blacksquare$
