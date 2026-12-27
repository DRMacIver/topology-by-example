---
name: Cantor cube refined along its Σ-product
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SigmaCantorTrace.Space
  module: TopologyByExample.Spaces.SigmaCantorTrace
forms:
  subject: the Cantor cube refined along its Σ-product
---
## Definition

Let $C=\{0,1\}^{\mathbb R}$ have the product topology, with each
factor discrete. Let $D$ be its
[Σ-product](../../families/sigma-powers/index.md), the functions taking
the value $1$ at only countably many coordinates.

Give $C$ the topology with basic neighbourhoods
$$
\{x\}\cup(U\cap D),
$$
where $U$ ranges over the ordinary open neighbourhoods of $x$ in the
cube. Two such neighbourhoods at $x$ intersect in one of the same form.
At each $y\in U\cap D$ the trace $U\cap D$ itself is a basic neighbourhood
contained in the displayed set. Denote the resulting space by $X$.

## Description

The [dense](density-at-most-c.md) set $D$ still has its original
topology. It witnesses [countable pracompactness](countably-pracompact.md),
[compact-boundedness](compact-bounded.md) and
[selective sequential pseudocompactness](selectively-sequentially-pseudocompact.md).
The whole space is [H-closed](h-closed.md) and satisfies
the [countable chain condition](countable-chain-condition.md). Yet
there is an open cover for which
[no countable set has full star](strongly-star-lindelof.md).
