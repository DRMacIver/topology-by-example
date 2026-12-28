---
name: A closed discrete cover of the Katětov extension of a countable space
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.countable, ~arg1.t2, result.sigma-closed-discrete]
status: lean
lean: TopologyByExample.KatetovExtension.sigmaClosedDiscrete
lean_proof: fun h k ↦ @TopologyByExample.KatetovExtension.sigmaClosedDiscrete _ _ h k
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of a
[countable](../properties/countable.md)
[Hausdorff](../properties/t2.md) space is
[σ-closed-discrete](../properties/sigma-closed-discrete.md).

## Proof

Take the [closed discrete remainder](katetov-extension-remainder.md)
and all the singletons of original points. The singletons are closed
because the [extension is Hausdorff](katetov-extension-t2.md).
This gives a countable cover by closed discrete sets. $\blacksquare$
