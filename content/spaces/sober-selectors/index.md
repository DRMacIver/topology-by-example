---
name: Sobrification of the space of partial selectors with finite deletions
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.SoberSelectors.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.SoberSelectors.nontrivial
lean:
  type: TopologyByExample.SoberSelectors.Space
  module: TopologyByExample.Spaces.SoberSelectors
forms:
  subject: the sobrification of the space of partial selectors with finite deletions
---
## Definition

Let $X$ be the [space of partial selectors with finite deletions](../cofinite-selector-topology/index.md).
Take as points all nonempty irreducible closed subsets of $X$. Here a
nonempty set is *irreducible* if any two open sets that meet it have
intersection meeting it.

The open sets of the resulting space $Y$ are
$$
U^*=\{K\in Y:K\cap U\ne\varnothing\},
$$
where $U$ runs through the open sets of $X$. This operation preserves
unions, and irreducibility gives $U^*\cap V^*=(U\cap V)^*$.

## Description

The singleton map embeds $X$ in $Y$, since $X$ is
[$T_1$](../../theorems/cofinite-refinement-t1.md) and the inverse image
of $U^*$ is $U$. Thus $Y$ still [fails $\alpha_4$](alpha-4.md).
It is [Noetherian](noetherian.md) and [completely Baire](completely-baire.md).
