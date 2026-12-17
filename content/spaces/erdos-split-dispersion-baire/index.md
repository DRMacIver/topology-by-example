---
name: Norm-shell dispersion extension of the sequence-split complete Erdős space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ErdosSplit.DispersionBaire
  module: TopologyByExample.Spaces.ErdosSplit
forms:
  subject: the norm-shell dispersion extension of the sequence-split complete Erdős space
---
## Definition

Let $E_c$ be [complete Erdős space](../complete-erdos-space/index.md), presented as all square-summable sequences with entries in $C = \{0\} \cup \{2^{-m} : m \in \mathbb{N}\}$, and let $f : E_c \to C^{\mathbb{N}}$ be the continuous injective coordinate map. Form the transfinite binary splitting space $X \subseteq E_c \times (\{0, 1\}^{\mathbb{R}})^{\omega_1}$ over a countable clopen basis for $C^{\mathbb{N}}$, with its proper projection $\pi : X \to E_c$ and continuous norm function $\nu(x) = \lVert \pi(x) \rVert$.

Adjoin a single point $\infty$ to $X$, setting $Y = X \cup \{\infty\}$, where a subset $U \subseteq Y$ is open if $U \cap X$ is open in $X$ and, whenever $\infty \in U$, there is a closed subset $F \subseteq \mathbb{R}$ of finite Lebesgue measure such that $X \setminus U \subseteq \nu^{-1}(F)$.

## Description

Like the [meagre variant](../erdos-split-dispersion-meagre/index.md), the point $\infty$ is a [dispersion point](has-dispersion-point.md) of $Y$, and $Y$ is [Hausdorff](t2.md), [regular](regular.md), [Lindelöf](lindelof.md), [separable](separable.md), [sequentially discrete](sequentially-discrete.md), [not locally connected](locally-connected.md), and [not $\sigma$-compact](sigma-compact.md), [contains $\beta\mathbb{N}$](contains-beta-nat.md), and has [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md). Because $E_c$ is completely metrizable, $X$ and therefore its dense extension $Y$ are [Baire](baire.md).
