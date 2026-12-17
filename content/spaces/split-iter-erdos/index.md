---
name: Sequence-split Erdős space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ErdosSplit.Erdos
  module: TopologyByExample.Spaces.ErdosSplit
forms:
  subject: the sequence-split Erdős space
---
## Definition

Let $E \subseteq \ell^2(\mathbb{N}, \mathbb{R})$ be [Erdős space](../erdos-space/index.md), consisting of all square-summable sequences of rational numbers, and let $f : E \to \mathbb{Q}^{\mathbb{N}}$ be the continuous injective map forgetting the $\ell^2$ norm and recording the sequence of coordinates in the countable product $\mathbb{Q}^{\mathbb{N}}$ with the product topology. Fix a countable clopen basis $\mathcal{B}$ for $\mathbb{Q}^{\mathbb{N}}$.

At each countable ordinal $\alpha < \omega_1$, list all countable-basis splitting recipes parametrized by $t \in \mathbb{R}$: each recipe consists of a point $c \in \mathbb{Q}^{\mathbb{N}}$, a pairwise disjoint sequence of clopen sets $(U_n)_{n \in \mathbb{N}}$ from $\mathcal{B}$ missing $c$, and a set $M \subseteq \mathbb{N}$. For $b \in E$, define $\Phi_\alpha(b)(t) \in \{0, 1\}$ to be $1$ if $f(b) \in U_n$ for some $n \in M$, and $0$ otherwise. The **sequence-split Erdős space** is the closed subspace
$$X \subseteq E \times (\{0, 1\}^{\mathbb{R}})^{\omega_1}$$
consisting of all pairs $(b, z)$ such that for every finite set $F \subseteq \omega_1 \times \mathbb{R}$ and every open neighbourhood $U$ of $b$ in $E$, there exists $b' \in U$ whose image $f(b')$ avoids all recipe centres in $F$ and satisfies $\Phi_\alpha(b')(t) = z(\alpha, t)$ for all $(\alpha, t) \in F$.

## Description

The coordinate projection $\pi : X \to E$ is a proper continuous surjection onto [Erdős space](../erdos-space/index.md), so $X$ is [Lindelöf](lindelof.md), [regular](regular.md), [totally separated](totally-separated.md), [separable](separable.md), [not $\sigma$-compact](sigma-compact.md), and [not of second category](second-category.md), with [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md). The transfinite binary splittings destroy all nontrivial convergent sequences, making $X$ [sequentially discrete](sequentially-discrete.md), and introduce copies of the Stone–Čech compactification of $\mathbb{N}$, so $X$ [contains $\beta\mathbb{N}$](contains-beta-nat.md). Because every clopen set in $X$ factors through $E$ outside the preimage of a countable subset of $\mathbb{Q}^{\mathbb{N}}$ and every slice of $E$ avoiding a countable set still has no nonempty bounded clopen subset, $X$ is [not zero-dimensional](zero-dimensional.md).
