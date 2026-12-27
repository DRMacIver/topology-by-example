---
name: "Dense isolated points in the two-pole extension"
kind: transfer
operator: two-pole-extension
rule: iff-all
property: dense-isolated-points
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.TwoPoleExtension.denseIsolated_iff
---
## Statement

For nonempty $X$, the [two-pole extension](../operators/two-pole-extension.md)
has [dense isolated points](../properties/dense-isolated-points.md) if and only if $X$ does.

## Proof

The [copy of $X$](two-pole-extension-open-embedding.md) is open,
and every neighbourhood of either pole contains $X$. Thus $X$
is dense in the extension. The poles are not isolated, and
the isolated points in $X$ stay isolated. Density of the
isolated points is therefore equivalent in the two spaces. $\blacksquare$
