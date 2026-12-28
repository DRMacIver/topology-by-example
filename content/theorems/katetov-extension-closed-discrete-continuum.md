---
name: Large closed discrete sets in Katětov extensions of spaces without isolated points
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.closed-discrete-continuum, arg1.has-isolated-point, result.closed-discrete-continuum]
status: lean
lean: TopologyByExample.KatetovExtension.closedDiscreteContinuum
lean_proof: fun h ↦ or_iff_not_imp_left.mpr fun hi ↦ TopologyByExample.KatetovExtension.closedDiscreteContinuum hi h
---
## Statement

If $X$ has no [isolated points](../properties/has-isolated-point.md)
and has a [closed discrete subset of size $\mathfrak c$](../properties/closed-discrete-continuum.md),
then its [Katětov extension](../operators/katetov-extension.md)
also has such a subset.

## Proof

Any such subset [stays closed and discrete](katetov-extension-crowded-sigma-closed-discrete.md)
in the extension. The inclusion is injective, so the cardinality is
unchanged. $\blacksquare$
