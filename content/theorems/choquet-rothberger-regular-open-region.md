---
name: A common region in regular open neighbourhoods from the strong Choquet game
kind: general
concerns:
  properties: [strongly-choquet, rothberger]
status: lean
lean: TopologyByExample.SatE.exists_region_of_choquet_rothberger
---
## Statement

Let $X$ be [strongly Choquet](../properties/strongly-choquet.md) and
[Rothberger](../properties/rothberger.md). Every nonempty open set
$O$ contains a nonempty open subset $W$ lying in all
[regular open](../properties/semiregular.md) neighbourhoods of some
point $p\in X$.

## Proof

Take $W$ as in the [open region theorem](choquet-open-selection-region.md)
for single selections. If every point had a regular open neighbourhood
omitting some point of $W$, these neighbourhoods would form an open
cover. One such neighbourhood $U$ would satisfy $W\subseteq\overline U$,
hence $W\subseteq\operatorname{int}\overline U=U$, a contradiction.
$\blacksquare$
