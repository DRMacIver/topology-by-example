---
name: The one-point compactification of Nyikos’s diamond Dowker space is hereditarily separable
kind: general
status: lean
axioms: [diamond]
lean: TopologyByExample.NyikosDowker.hereditarilySeparable_onePoint
concerns:
  spaces: [nyikos-diamond-dowker]
  operators: [one-point-compactification]
  properties: [hereditarily-separable]
---
## Statement

Assume [diamond](../axioms/diamond.md). The
[one-point compactification](../operators/one-point-compactification.md)
of [Nyikos’s diamond Dowker space](../spaces/nyikos-diamond-dowker/index.md)
is [hereditarily separable](../properties/hereditarily-separable.md).

## Proof

In any subspace, the part lying in the original space has a countable
dense subset by [hereditary separability](../spaces/nyikos-diamond-dowker/hereditarily-separable.md).
Adjoining $\infty$ to this subset if it belongs to the subspace gives a
countable dense subset of the whole subspace. $\blacksquare$
