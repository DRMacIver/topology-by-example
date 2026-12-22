---
name: Pseudonormality for spaces with indiscrete fibres
kind: general
concerns: {properties: [artinian, pseudonormal, countable]}
status: lean
lean: TopologyByExample.IndiscreteFibres.pseudonormal_iff
---
## Statement

Let $p:Y\to X$ exhibit $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
of sizes $m_x$ over an [Artinian](../properties/artinian.md) space $X$.
Then $Y$ is [pseudonormal](../properties/pseudonormal.md)
if and only if the following condition holds.

Suppose some point specialises to both $y$ and $z$ in $X$.
If $\overline{\{y\}}$ is countable and $m_a$ is countable for every
$a\in\overline{\{y\}}$, then $y$ and $z$ have a common specialisation.

## Proof

In an Alexandrov space two disjoint closed sets cannot be separated
by open neighbourhoods exactly when some point specialises to a point
of each set. Indeed, the least open neighbourhood of either set is
the union of the least open neighbourhoods of its points. If one of
the closed sets is countable, the same obstruction holds after replacing
both by the closures of the two selected points.

Apply this test to $Y$, which is
[Artinian](artinian-indiscrete-fibres.md), hence
[Alexandrov](artinian-implies-alexandrov.md). The projection preserves
and reflects specialisation, so each point closure is the full inverse
image of the corresponding point closure in $X$. This inverse image is
countable precisely when the closure in $X$ and every fibre over it
are countable. The two closures meet exactly when the two projected
points have a common specialisation. This gives the stated criterion. $\blacksquare$
