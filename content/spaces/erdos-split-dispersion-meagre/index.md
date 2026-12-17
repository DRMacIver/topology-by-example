---
name: Norm-shell dispersion extension of the sequence-split Erdős space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ErdosSplit.DispersionMeagre
  module: TopologyByExample.Spaces.ErdosSplit
forms:
  subject: the norm-shell dispersion extension of the sequence-split Erdős space
---
## Definition

Let $X$ be the [sequence-split Erdős space](../split-iter-erdos/index.md), with its proper projection $\pi : X \to E$ onto [Erdős space](../erdos-space/index.md), and let $\nu : X \to \mathbb{R}$ be the continuous nonnegative function $\nu(x) = \lVert \pi(x) \rVert$.

Adjoin a single point $\infty$ to $X$, setting $Y = X \cup \{\infty\}$. Declare $U \subseteq Y$ to be open if $U \cap X$ is open in $X$ and, whenever $\infty \in U$, there is a closed subset $F \subseteq \mathbb{R}$ of finite Lebesgue measure such that $X \setminus U \subseteq \nu^{-1}(F)$.

## Description

The point $\infty$ is a [dispersion point](has-dispersion-point.md) of $Y$, since $Y \setminus \{\infty\} = X$ is totally disconnected while no nonempty clopen subset of $X$ can have $\nu$-image inside a closed subset of $\mathbb{R}$ of finite Lebesgue measure. The space $Y$ is [Hausdorff](t2.md), [regular](regular.md), [Lindelöf](lindelof.md), [separable](separable.md), [sequentially discrete](sequentially-discrete.md), [not locally connected](locally-connected.md), [not of second category](second-category.md), and [not $\sigma$-compact](sigma-compact.md), [contains $\beta\mathbb{N}$](contains-beta-nat.md), and has [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md).
