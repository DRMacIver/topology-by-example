---
name: Bouquet of four-point circles with cofinite open neighbourhoods
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteEarring.Space
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle09
forms:
  subject: the bouquet of four-point circles with cofinite open neighbourhoods
---
## Definition

Take the underlying set of the
[shrinking bouquet of four-point circles](../four-point-circle-earring/index.md),
with common point $o$ and three further points $p_n,a_n,b_n$ on
each circle, indexed by $n\in\mathbb N$.

A subset $U$ is open if it is empty or if it has finite complement and
satisfies the following condition for every $n$. If $o\in U$ or $p_n\in U$,
then $a_n,b_n\in U$. Equivalently, take the intersection of the original
bouquet topology with the cofinite topology.

## Description

The resulting space is [Noetherian](noetherian.md),
[hyperconnected](hyperconnected.md) and [path connected](path-connected.md).
The change of topology
[preserves the continuous maps from locally path connected spaces](results/maps.md).
In particular the essential loops in arbitrarily small neighbourhoods
of $o$ still prevent
[semilocal simple connectedness](semilocally-simply-connected.md).
