---
name: Density at most continuum in Katětov extensions
kind: transfer
operator: katetov-extension
rule: iff-all
property: density-at-most-c
status: lean
lean: TopologyByExample.KatetovExtension.density_le_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$
has [density at most $\mathfrak c$](../properties/density-at-most-c.md)
if and only if $X$ does.

## Proof

A dense subset of $X$ stays dense in the extension because
[$X$ is dense](katetov-extension-dense.md). Conversely, a dense
subset of the extension meets $X$ in a dense subset of $X$ because
[$X$ is open](katetov-extension-embedding.md). Neither operation
increases cardinality. $\blacksquare$
