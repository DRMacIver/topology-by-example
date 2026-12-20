---
name: "Cone blow-up of the Cantor tree metric amalgam over the rationals"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamCone.AmalgamRatCone.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamCone.AmalgamRatCone.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamCone.AmalgamRatCone.nontrivial}
lean:
  type: TopologyByExample.LiphamCone.AmalgamRatCone
  module: TopologyByExample.Spaces.LiphamConeWitnesses
forms:
  subject: "the cone blow-up of the Cantor tree metric amalgam over the rationals"
---
## Definition

Let $X$ be the
[Cantor tree metric amalgam](../cantor-tree-metric-amalgam/index.md) with its
complete metric $d$, let $D \subseteq X$ be its countable core, and fix a point
$p \in X \setminus D$. Choose a sequence $(q_m)_{m \in \mathbb{N}}$ listing the
rationals $\mathbb{Q}$, and let $(m_k)_{k \in \mathbb{N}}$ be a sequence of
natural numbers taking every value infinitely often. Let
$C_u(\mathbb{Q}) = \{v\} \cup (\mathbb{Q} \times (0, 1])$ be the
[uniform-height cone](../../operators/uniform-cone.md) over $\mathbb{Q}$, with
apex $v$.

Define a map $\gamma \colon (0, \infty) \to C_u(\mathbb{Q})$ as follows. On each
open interval $J_k = (\frac{1}{k+2}, \frac{1}{k+1})$ put
$\gamma(t) = (q_{m_k}, h_k(t))$, where $h_k(t) \in (0, 1]$ rises linearly from
$0$ at the left end of $J_k$ to $1$ at its midpoint and falls linearly back to
$0$ at its right end. At all other $t > 0$ put $\gamma(t) = v$. The map is
continuous, because the neighbourhoods of $v$ contain all points of small
height.

The space is the subspace
$$
Z = \{(x, \gamma(d(x, p))) : x \in X \setminus \{p\}\}
\cup \bigl(\{p\} \times \mathbb{Q} \times \{1\}\bigr)
$$
of $X \times C_u(\mathbb{Q})$. Write $\Gamma$ for the first part of this union,
and identify the second with $\mathbb{Q}$. Let $\pi \colon Z \to X$ be the first
projection.

The set $\Gamma = \pi^{-1}(X \setminus \{p\})$ is open in $Z$, and $\pi$ maps it
homeomorphically onto $X \setminus \{p\}$, since $\gamma$ is continuous. The set
$\mathbb{Q} = \pi^{-1}(p)$ is closed, with its usual topology. Moreover $\Gamma$
is dense in $Z$: since $X$ is connected, $d(\cdot, p)$ takes every value in some
interval $(0, \delta)$, and $\gamma$ reaches the point $(q_m, 1)$ at arbitrarily
small values of its argument, for every $m$.

## Description

The space is [metrizable](metrizable.md), [Baire](baire.md),
[biconnected](biconnected.md) and [not separable](separable.md), but
[not completely metrizable](completely-metrizable.md), because it contains the
rationals as a closed subspace. It has
[no dispersion point](has-dispersion-point.md), although it
[has a countable dispersion set](has-countable-dispersion-set.md), and it is
[not homogeneous](homogeneous.md).
