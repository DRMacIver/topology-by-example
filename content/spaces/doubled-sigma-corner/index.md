---
name: A doubled corner of a countable-support cube
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubledSigmaCorner.Space
  module: TopologyByExample.Spaces.DoubledSigmaCorner
forms:
  subject: the cube with doubled corner
---
## Definition

Let $\mathcal F$ be the set of finite subsets of $\mathbb R$ and put
$I=\mathcal P(\mathcal F\times\mathbb N)$. Give $\{0,1\}^I$ the product
topology, with each factor discrete. The support of $x$ is the set of
coordinates $i$ with $x(i)=1$. In the cube take the subspace $B$
consisting of all points with countable support and the all-ones point $p$.

Take the disjoint union of two copies of $B$ and identify corresponding
points except for $p$, with the quotient topology. Call the images of the
two copies the sheets, and write $\pi$ for the projection to $B$.

## Description

The corner $p$ is [nonisolated](closed-retracts.md) in $B$, yet
[every compact subset of $B$ containing $p$ isolates it](k1-hausdorff.md).
Thus the doubled space has a [nonclosed retract](closed-retracts.md)
although its [compact subspaces are Hausdorff](k1-hausdorff.md).
It is also [ω-bounded](omega-bounded.md).
