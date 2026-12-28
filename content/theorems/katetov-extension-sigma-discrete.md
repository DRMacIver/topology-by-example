---
name: σ-discreteness of the Katětov extension
kind: transfer
operator: katetov-extension
rule: iff-all
property: sigma-discrete
status: lean
lean: TopologyByExample.KatetovExtension.sigmaDiscrete_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$
is [σ-discrete](../properties/sigma-discrete.md)
if and only if $X$ is.

## Proof

A countable cover of $X$ by discrete subspaces extends to one of
the whole space by adjoining the [discrete remainder](katetov-extension-remainder.md).
Conversely restricting such a cover to the original copy preserves
discreteness. $\blacksquare$
