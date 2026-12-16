---
name: Infinite real projective space
aliases: ['$\mathbb{R}P^\infty$']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.InfiniteRealProjectiveSpace.nonempty}
lean:
  type: TopologyByExample.InfiniteRealProjectiveSpace
  module: TopologyByExample.Spaces.InfiniteRealProjectiveSpace
forms:
  subject: infinite real projective space
---
## Definition

Let $S^\infty$ be the set of finitely supported real sequences $x = (x_0, x_1, \dots)$ with $\sum_{k=0}^\infty x_k^2 = 1$, equipped with the weak topology induced by the inclusions $\iota_n : S^n \hookrightarrow S^\infty$ of the finite-dimensional unit spheres $S^n \subseteq \mathbb{R}^{n+1}$ (so $U \subseteq S^\infty$ is open if and only if $\iota_n^{-1}(U)$ is open in $S^n$ for every $n \in \mathbb{N}$). **Infinite real projective space**, written $\mathbb{R}P^\infty$, is the quotient of $S^\infty$ by the antipodal equivalence relation $x \sim -x$.

## Description

The space $\mathbb{R}P^\infty$ is [aspherical](aspherical.md) and [rationally acyclic](rationally-acyclic.md), has [cardinality $\mathfrak{c}$](cardinality-c.md), and [does not have finitely generated total homology](finitely-generated-homology.md) because its integral singular homology is nonzero in infinitely many degrees. Since [acyclic spaces have finitely generated total homology](../../theorems/acyclic-implies-finitely-generated-homology.md), it is not acyclic.
