---
name: 'Countable CW wedge of Moore spaces $M(\mathbb{Z}/2, 2)$'
aliases: ['$\bigvee_{n \in \mathbb{N}} M(\mathbb{Z}/2, 2)$', 'countable CW wedge of suspended real projective planes']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CountableWedgeMooreZ2.nonempty}
lean:
  type: TopologyByExample.CountableWedgeMooreZ2
  module: TopologyByExample.Spaces.CountableWedgeMooreSpacesZ2
forms:
  subject: 'the countable CW wedge of Moore spaces $M(\mathbb{Z}/2, 2)$'
---
## Definition

Let $M = \Sigma \mathbb{R}P^2$ be the [suspension of the real projective plane](../suspended-projective-plane/index.md) (a model of the Moore space $M(\mathbb{Z}/2, 2) = S^2 \cup_2 e^3$), and let $p_0 \in M$ be its bottom pole. The **countable CW wedge of Moore spaces $M(\mathbb{Z}/2, 2)$**, written $X = \bigvee_{n \in \mathbb{N}} M$, is the quotient of $\mathbb{N} \times M$ obtained by identifying all points $(n, p_0)$ to a single point $q$, equipped with the weak topology induced by the summand inclusions $\iota_n : M \hookrightarrow X$ (so $U \subseteq X$ is open if and only if $\iota_n^{-1}(U)$ is open in $M$ for every $n \in \mathbb{N}$). Write $X_N = \bigcup_{n < N} \iota_n(M)$ for the $N$-th finite stage.

## Description

The space $X$ is [simply connected](simply-connected.md) and [rationally acyclic](rationally-acyclic.md), yet [not aspherical](aspherical.md) and [does not have finitely generated total homology](finitely-generated-homology.md). Since [simply connected spaces have trivial first homology](../../theorems/simply-connected-implies-trivial-first-homology.md), it has trivial first homology.
