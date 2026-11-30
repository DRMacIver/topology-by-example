---
name: A space with a dense open Baire subspace is a Baire space
kind: general
status: lean
lean: TopologyByExample.baireSpace_of_isOpen_of_dense
concerns:
  properties: [baire]
---
## Statement

Let $U$ be a dense open subset of a space $X$ that is a [Baire space](../properties/baire.md) in
the subspace topology. Then $X$ is a Baire space.

## Proof

Let $\mathcal{V}$ be a countable family of dense open subsets of $X$. For $V \in \mathcal{V}$
the set $V \cap U$ is open in $U$. It is dense in $U$: a nonempty set $W$ open in $U$ is open in
$X$, since $U$ is open, so it meets the dense set $V$, and $W \cap V \subseteq V \cap U$. Since
$U$ is a Baire space, $D = \bigcap_{V \in \mathcal{V}} (V \cap U)$ is dense in $U$ (for empty
$\mathcal{V}$, $D = U$). Then $D$ is dense in $X$: a nonempty open set $W \subseteq X$ meets the
dense set $U$, so $W \cap U$ is a nonempty open subset of $U$ and meets $D$. As
$D \subseteq \bigcap \mathcal{V}$, the intersection $\bigcap \mathcal{V}$ is dense in $X$.
$\blacksquare$
