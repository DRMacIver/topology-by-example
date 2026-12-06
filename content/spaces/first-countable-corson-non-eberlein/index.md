---
name: Todorčević’s first-countable Corson non-Eberlein compactum
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.FirstCountableCorsonNonEberlein.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.FirstCountableCorsonNonEberlein.nontrivial
lean:
  type: TopologyByExample.FirstCountableCorsonNonEberlein.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 6 (Todorčević), §9, Theorem 9.14
  - source: encyclopedia-general-topology
    locator: Corson compacta
forms:
  subject: Todorčević’s first-countable Corson non-Eberlein compactum
---
## Definition

Fix a stationary co-stationary subset $A \subseteq \omega_1$ together with an injective binary coding of $A$ realising every finite binary word cofinally in $A$, and let $T$ be the tree of pairs $(s, w)$ where $s \subseteq A$ is a bounded closed subset of $\omega_1$ and $w \in 2^{<\omega}$, ordered by end-extension gated by the code of $\min(s_2 \setminus s_1)$. **Todorčević’s first-countable Corson non-Eberlein compactum** is the closed subspace $X \subseteq \{0, 1\}^T$ of characteristic functions of nonempty downward-closed chains in $T$ without a top element.

## Description

Every chain in $T$ is countable, so $X$ is [Corson compact](../../properties/corson-compact.md), [zero-dimensional](../../properties/zero-dimensional.md), [first countable](../../properties/first-countable.md), [hereditarily paracompact](../../properties/hereditarily-paracompact.md), and of [cardinality at most continuum](../../properties/cardinality-at-most-c.md). Because $A$ is stationary, no $\sigma$-point-finite family of open sets can $T_0$-separate $X$, so $X$ is [not Eberlein compact](../../properties/eberlein-compact.md) and fails the [countable chain condition](../../properties/countable-chain-condition.md).
