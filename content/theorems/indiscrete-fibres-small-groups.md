---
name: Finite and countable homeomorphism groups of spaces with indiscrete fibres
kind: general
concerns: {properties: [t0, countable-homeomorphism-group, finite-homeomorphism-group]}
status: lean
lean: TopologyByExample.IndiscreteFibres.size_group
---
## Statement

Let $p:Y\to X$ exhibit $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
of sizes $m_x$ over a [T₀ space](../properties/t0.md) $X$.
Let $G$ consist of the homeomorphisms $d$ of $X$ satisfying
$m_{d(x)}=m_x$ for every $x$.

The homeomorphism group of $Y$ is
[finite](../properties/finite-homeomorphism-group.md)
if and only if $G$ is finite, every fibre is finite and only
finitely many fibres have more than one point.
For [countability](../properties/countable-homeomorphism-group.md)
the criterion is the same except that $G$ need only be countable.

## Proof

Let $A$ be the union of the nonsingleton fibres. Its elements are
exactly the points with a distinct topologically indistinguishable partner.
If the homeomorphism group of $Y$ is countable, then
[$A$ is finite](countable-homeomorphism-group-finite-inseparable-points.md).
Since the [action on fibres](indiscrete-fibres-fixed-points.md)
maps this group onto $G$, the required bound on $G$ follows in
each case.

Conversely, the two finiteness conditions on the fibres imply
that $A$ is finite. A homeomorphism of $Y$ is determined by its
permutation of $A$ and the element of $G$ it induces, since
the latter determines all images of singleton fibres.
There are only finitely many choices for the permutation of $A$,
which gives both assertions. $\blacksquare$
