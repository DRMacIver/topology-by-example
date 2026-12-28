---
name: Local Lindelöfness in Katětov extensions of discrete spaces
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.discrete, ~result.locally-lindelof, arg1.countable]
status: lean
lean: TopologyByExample.KatetovExtension.countable_of_discrete_of_locallyLindelof
lean_proof: fun h ↦ @TopologyByExample.KatetovExtension.countable_of_discrete_of_locallyLindelof _ _ h
---
## Statement

If the [Katětov extension](../operators/katetov-extension.md) of a
[discrete](../properties/discrete.md) space $X$ is
[locally Lindelöf](../properties/locally-lindelof.md), then $X$ is
[countable](../properties/countable.md).

## Proof

Each Lindelöf neighbourhood in the extension is
[countable](katetov-extension-discrete-lindelof-subspaces.md).
Its interior is countable too, so such interiors form an open
cover by countable sets. The extension is
[H-closed](katetov-extension-h-closed.md), hence finitely many of
the interiors have [dense union](quasi-h-closed-dense-union.md).
Their union is countable and contains $X$, since each original
point is isolated. $\blacksquare$
