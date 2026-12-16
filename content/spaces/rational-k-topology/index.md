---
name: Rational K-topology on the real line
aliases: [real line with rationals deleted from open sets]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.RationalKTopology"
  module: TopologyByExample.Spaces.RealAndMetric.Bundle11
forms:
  subject: the rational K-topology on the real line
---
## Definition

The **rational K-topology** on $\mathbb{R}$ is the topology whose open sets are the sets $U \setminus B$,
where $U$ is open in the Euclidean topology and $B$ is a set of rational numbers. It is obtained
from the [K-topology](../k-topology/index.md) by replacing the set $\{1/n : n \ge 1\}$ with $\mathbb{Q}$.

These sets form a topology. The sets $\emptyset$ and $\mathbb{R}$ are of this form, and
$$(U_1 \setminus B_1) \cap (U_2 \setminus B_2) = (U_1 \cap U_2) \setminus (B_1 \cup B_2).$$
For a union, $\bigcup_i (U_i \setminus B_i) = U \setminus B$ with $U = \bigcup_i U_i$ and
$B = U \setminus \bigcup_i (U_i \setminus B_i)$, where $B \subseteq \mathbb{Q}$ because a point of
$U_i$ outside $U_i \setminus B_i$ lies in $B_i$.

## Description

The topology is finer than the Euclidean topology, so it is [Hausdorff](t2.md). The sets
$(a, b) \setminus \mathbb{Q}$ and $(a, b) \setminus (\mathbb{Q} \setminus \{q\})$, for rationals
$a < b$ and $q$, form a countable base, so it is [second countable](second-countable.md). Every
set of rationals is closed. The set of irrationals together with one further point is open and carries
the Euclidean topology, so the space is [locally metrizable](locally-metrizable.md). The set of irrationals
is a dense open subspace which is a Baire space, so the space is a
[Baire space](baire.md). The closed set $\mathbb{Q}$ and an irrational point cannot be separated by open
sets, so the space is [not regular](regular.md), and the rationals form a closed discrete set whose
points cannot be separated by disjoint open sets, so the space is
[not collectionwise Hausdorff](collectionwise-hausdorff.md). It is [not locally connected](locally-connected.md),
because a connected neighbourhood of a rational inside the irrationals together with that rational would be the single point,
which is not open. Finally, the sets $\{q_k : k \ge n\}$ of rationals are closed and
decrease to the empty set, and every open set containing one of them is dense, so by the Baire category
theorem the space is [not countably metacompact](countably-metacompact.md).
