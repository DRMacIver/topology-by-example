---
name: Closed discrete covers in Katětov extensions of spaces without isolated points
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.sigma-closed-discrete, arg1.has-isolated-point, result.sigma-closed-discrete]
status: lean
lean: TopologyByExample.KatetovExtension.sigmaClosedDiscrete_of_crowded
lean_proof: fun h ↦ or_iff_not_imp_left.mpr fun hi ↦ @TopologyByExample.KatetovExtension.sigmaClosedDiscrete_of_crowded _ _ hi h
---
## Statement

If $X$ is [σ-closed-discrete](../properties/sigma-closed-discrete.md)
and has no [isolated points](../properties/has-isolated-point.md),
then its [Katětov extension](../operators/katetov-extension.md) is
σ-closed-discrete.

## Proof

Let $D$ be closed discrete in $X$. Its interior is empty, since any
interior point would be isolated in $X$. Thus $X\setminus D$ is
dense open and belongs to every added trace. It follows that $D$
remains closed in the extension and it remains discrete by the
[embedding of $X$](katetov-extension-embedding.md).

Keep the original countable closed discrete cover and add the
[closed discrete remainder](katetov-extension-remainder.md).
$\blacksquare$
