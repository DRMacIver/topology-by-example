---
name: Todorčević's Corson non-Eberlein compactum
aliases: ['Tree space of a non-special $\mathbb{R}$-chain tree']
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.TodorcevicCorsonCompact.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.TodorcevicCorsonCompact.nontrivial
lean:
  type: TopologyByExample.TodorcevicCorsonCompact.Space
  module: TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
forms:
  subject: Todorčević's Corson non-Eberlein compactum
---
## Definition

Let $T$ be the tree of subsets $s \subseteq \mathbb{R} \times \mathbb{R}$ on which the first projection $\pi_1 : \mathbb{R} \times \mathbb{R} \to \mathbb{R}$ is injective and $\pi_1(s)$ is a well-ordered bounded-above subset of $\mathbb{R}$, ordered by end-extension on the first coordinate: $s \le t$ if and only if $s \subseteq t$ and $\pi_1(p) < \pi_1(q)$ whenever $p \in s$ and $q \in t \setminus s$. **Todorčević's Corson non-Eberlein compactum** is the closed subspace $X \subseteq \{0, 1\}^{T}$ consisting of all characteristic functions of downward-closed chains in $T$ (subsets $C \subseteq T$ such that any two elements of $C$ are comparable and $s \le t \in C$ implies $s \in C$).

## Description

Every chain in $T$ is countable because any well-ordered subset of $\mathbb{R}$ is countable, so $X$ embeds into the $\Sigma$-product $\Sigma(\mathbb{R}^{T})$ and is [Corson compact](corson-compact.md), [zero-dimensional](zero-dimensional.md), and of [cardinality at most continuum](cardinality-at-most-c.md). On the other hand, because $T$ is non-special, $X$ admits no $\sigma$-point-finite $T_0$-separating family of open sets and is therefore [not Eberlein compact](eberlein-compact.md). It also fails the [countable chain condition](countable-chain-condition.md), is [not first countable](first-countable.md), and is [not scattered](scattered.md).
