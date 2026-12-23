---
name: Dense open topology on ultrafilters with levels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.NovakDenseTopology.Coarse
  module: TopologyByExample.Spaces.NovakDenseTopology
forms:
  subject: the dense open topology on ultrafilters with levels
---
## Definition

Let $E$ be the space of [ultrafilters with finite sequences as levels](../novak-suffix-level-space/index.md). The space $X$ has the same points as $E$. Its nonempty open sets are the dense open subsets of $E$. This is a topology, since the intersection of two dense open sets is dense and open, and so is every union of dense open sets that is not empty.

The sets $N(S,l)$ and the levels $\lambda(x)$ are those of the definition of $E$.

## Description

The space is [hyperconnected](hyperconnected.md) and [countably compact](countably-compact.md), and [only sequences that are eventually constant converge](sequentially-discrete.md). It is [not a Baire space](baire.md).
