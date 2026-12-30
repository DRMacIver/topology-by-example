---
name: 'A Luzin set exists exactly when some uncountable T₀ nodec space has countable π-weight and countable extent'
kind: general
concerns:
  properties: [nodec, t0, countable-pi-weight, countable-extent, countable]
status: lean
lean: TopologyByExample.NodecObstruction.iff_uncountable
---
## Statement

[A Luzin set exists](../axioms/exists-luzin-set.md) if and only
if there is an uncountable $T_0$ [nodec](../properties/nodec.md)
space of [countable π-weight](../properties/countable-pi-weight.md)
and [countable extent](../properties/countable-extent.md).

## Proof

A Luzin set gives a [Hausdorff Lindelöf example](luzin-nodec-refinement.md)
on a dense Luzin set, and Lindelöf spaces have
[countable extent](lindelof-implies-countable-extent.md).
Conversely, in the absence of a Luzin set such a space would
[be countable](no-luzin-set-t0-nodec-pi-weight-extent-countable.md). $\blacksquare$
