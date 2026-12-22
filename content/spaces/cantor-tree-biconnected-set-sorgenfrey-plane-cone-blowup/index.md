---
name: "Cone blow-up of the Cantor tree biconnected set over the Sorgenfrey plane"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamCone.SorgenfreyPlaneCone.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamCone.SorgenfreyPlaneCone.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamCone.SorgenfreyPlaneCone.nontrivial}
lean:
  type: TopologyByExample.LiphamCone.SorgenfreyPlaneCone
  module: TopologyByExample.Spaces.LiphamConeWitnesses
forms:
  subject: "the cone blow-up of the Cantor tree biconnected set over the Sorgenfrey plane"
---
## Definition

Let $M$ be the
[Cantor tree biconnected set](../cantor-tree-biconnected-set/index.md) with the
Euclidean metric $d$, let $D \subseteq M$ be its countable dense core, and fix a
point $p \in M \setminus D$. Let $F = \mathbb{S} \times \mathbb{S}$ be the
[Sorgenfrey plane](../sorgenfrey-plane/index.md), choose a sequence
$(q_m)_{m \in \mathbb{N}}$ dense in $F$, and let $(m_k)_{k \in \mathbb{N}}$ be a
sequence of natural numbers taking every value infinitely often. Let
$C_u(F) = \{v\} \cup (F \times (0, 1])$ be the
[uniform-height cone](../../operators/uniform-cone.md) over $F$, with apex $v$.

Define a map $\gamma \colon (0, \infty) \to C_u(F)$ as follows. On each open
interval $J_k = (\frac{1}{k+2}, \frac{1}{k+1})$ put
$\gamma(t) = (q_{m_k}, h_k(t))$, where $h_k(t) \in (0, 1]$ rises linearly from
$0$ at the left end of $J_k$ to $1$ at its midpoint and falls linearly back to
$0$ at its right end. At all other $t > 0$ put $\gamma(t) = v$. The map is
continuous, because the neighbourhoods of $v$ contain all points of small
height.

The space is the subspace
$$
Z = \{(x, \gamma(d(x, p))) : x \in M \setminus \{p\}\}
\cup \bigl(\{p\} \times F \times \{1\}\bigr)
$$
of $M \times C_u(F)$. Write $\Gamma$ for the first part of this union, and
identify the second with $F$. Let $\pi \colon Z \to M$ be the first projection.

The set $\Gamma = \pi^{-1}(M \setminus \{p\})$ is open in $Z$, and $\pi$ maps it
homeomorphically onto $M \setminus \{p\}$, since $\gamma$ is continuous. The set
$F = \pi^{-1}(p)$ is closed, with its usual topology. Moreover $\Gamma$ is dense
in $Z$: since $M$ is connected, $d(\cdot, p)$ takes every value in some interval
$(0, \delta)$, and $\gamma$ reaches the point $(q_m, 1)$ at arbitrarily small
values of its argument, for every $m$.

## Description

Around the point $p$ the space carries a whole copy of the Sorgenfrey plane, so
a property passed to closed subspaces fails for $Z$ whenever it fails for
that plane; yet $Z$ stays [biconnected](biconnected.md). It is [Hausdorff](t2.md),
[completely regular](completely-regular.md),
[first countable](first-countable.md) and [separable](separable.md), but
[not normal](normal.md) and [not Lindelöf](lindelof.md). It has
[no dispersion point](has-dispersion-point.md), although it
[has a countable dispersion set](has-countable-dispersion-set.md).
