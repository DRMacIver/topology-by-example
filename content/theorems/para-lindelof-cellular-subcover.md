---
name: 'Subcovers bounded by a disjoint open family'
kind: general
concerns:
  properties: [para-lindelof, countable-chain-condition, hereditarily-lindelof]
status: lean
lean: TopologyByExample.ExtremalExtent.cellular_cover
---
## Statement

Suppose every open subspace of $X$ is
[para-Lindelöf](../properties/para-lindelof.md).
For every family of open sets in $X$ there are a subfamily
$\mathcal S$ with the same union and a pairwise disjoint family
$\mathcal A$ of nonempty open sets in $X$ such that
$|\mathcal S|\leq|\mathcal A|\cdot\aleph_0$.

## Proof

In the union $O$ of the given family take a locally countable
open refinement $\mathcal V$. By Zorn's lemma choose a maximal
pairwise disjoint family $\mathcal A$ of nonempty open subsets
of $O$ each meeting at most countably many members of $\mathcal V$.
Unions of chains preserve this property. Since $O$ is open, these
sets are open in $X$.

The union of $\mathcal A$ is dense in $O$. Otherwise one could
shrink a nonempty open set missing it to a smaller nonempty open
set meeting at most countably many members of $\mathcal V$, then
add this set to $\mathcal A$.

Every nonempty member of $\mathcal V$ thus meets some member of
$\mathcal A$. There are at most $|\mathcal A|\cdot\aleph_0$ such
members of $\mathcal V$. Choosing a containing member of the
original family for each one gives $\mathcal S$. $\blacksquare$
