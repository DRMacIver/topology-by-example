---
name: 'Hereditarily separable almost P-spaces have countable $\pi$-weight'
kind: implication
hypotheses: [hereditarily-separable, almost-p-space]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.AlmostPSpace.countablePiWeight
---
## Statement

Every [hereditarily separable](../properties/hereditarily-separable.md)
[almost P-space](../properties/almost-p-space.md) has
[countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Choose a countable dense set $D$. For each $d\in D$, the intersection
of all open neighbourhoods of $d$ has
[nonempty interior](hereditarily-separable-almost-p-space-neighbourhood-intersection.md).
These interiors form a $\pi$-base. Indeed, every nonempty open set
contains some $d\in D$ and hence the corresponding interior.
$\blacksquare$
