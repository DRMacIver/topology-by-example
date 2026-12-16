---
name: '$\omega_1$ with $\omega$-fold doubled limit ordinals'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OmegaOneDoubledLimits
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle11
forms:
  subject: '$\omega_1$ with $\omega$-fold doubled limit ordinals'
---
## Definition

Let $\mathrm{Lim}$ be the set of nonzero countable limit ordinals, and let
$$X = \omega_1 \cup \{\lambda^{(k)} : \lambda \in \mathrm{Lim},\; k \in \mathbb{N}\}$$
be the disjoint union of the [first uncountable ordinal](../omega-one/index.md) $\omega_1$ with $\mathbb{N}$ copies of each $\lambda \in \mathrm{Lim}$. A subset $U \subseteq X$ is open if and only if $U \cap \omega_1$ is open in the order topology of $\omega_1$ and, for every $\lambda \in \mathrm{Lim}$ and $k \in \mathbb{N}$ with $\lambda^{(k)} \in U$, there exists $\alpha < \lambda$ such that $(\alpha, \lambda) \subseteq U$. These sets form a topology, since both conditions are preserved by arbitrary unions and finite intersections (taking the maximum of two lower bounds below $\lambda$).

The subspace $\omega_1$ is open and retains its order topology. For each $\lambda \in \mathrm{Lim}$ and $k \in \mathbb{N}$, the set $\{\lambda^{(k)}\} \cup [0, \lambda)$ is open in $X$ and homeomorphic to the closed initial segment $[0, \lambda]$ of $\omega_1$ via the map sending $\lambda^{(k)}$ to $\lambda$ and fixing $[0, \lambda)$ pointwise.

## Description

Every point of $\omega_1$ lies in an open initial segment $[0, \alpha]$, and every doubled point $\lambda^{(k)}$ lies in the open neighbourhood $\{\lambda^{(k)}\} \cup [0, \lambda) \cong [0, \lambda]$. Since each $[0, \alpha]$ is a countable compact Hausdorff first-countable space, it is countable and metrizable; thus $X$ is [locally countable](locally-countable.md) and [locally metrizable](locally-metrizable.md), hence locally pseudometrizable and T₁. It is also [scattered](scattered.md).

Because $\omega$ and $\omega^{(0)}$ have no disjoint neighbourhoods, $X$ is [not Hausdorff](t2.md) and [not collectionwise Hausdorff](collectionwise-hausdorff.md), and therefore not weakly infinite-dimensional. A pressing-down argument on the decreasing closed discrete sets $F_n = \{\lambda^{(k)} : \lambda \in \mathrm{Lim},\; k \ge n\}$ shows that $X$ is [not countably metacompact](countably-metacompact.md), hence not countably paracompact. Finally, the points $\omega^n \in \omega_1$ have Cantor–Bendixson rank $n$, so they lie in pairwise distinct homeomorphism orbits and $X$ does [not have finitely many orbits](finitely-many-orbits.md).
