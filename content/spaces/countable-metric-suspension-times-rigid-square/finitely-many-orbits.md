---
value: false
status: lean
lean: TopologyByExample.UniformSpikes.Product.square_many
lean_proof: >-
  TopologyByExample.UniformSpikes.Product.square_many (ℕ × Bool) true
---
Let $P$ be the finite set of [poles of $H$](../countable-metric-suspension/compact.md).
The points without compact neighbourhoods are exactly those in
$P\times K$. Indeed a compact neighbourhood of such a point
would project to a compact neighbourhood of a pole. At any other
point take the product of a compact neighbourhood in $H$ with the
[compact square](../rigid-square/compact.md).

Every homeomorphism preserves $P\times K$ and hence permutes its
components $\{p\}\times K$. These are the components since $P$ is
discrete and $K$ is [contractible](../rigid-square/contractible.md), hence connected.
The induced homeomorphism from one copy of $K$ to another must
preserve the square coordinate by [rigidity](../rigid-square/rigid.md).
Thus distinct points in any one of these copies belong to distinct
orbits. There are infinitely many since $K$ contains the unit square. $\blacksquare$
