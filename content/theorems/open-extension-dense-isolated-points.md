---
name: 'Dense isolated points in an open extension'
kind: transfer
operator: open-extension
rule: iff-all
property: dense-isolated-points
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.denseIsolated_iff
---
## Statement

For nonempty $X$, the [open extension](../operators/open-extension.md)
$X^{\triangledown}$ has [dense isolated points](../properties/dense-isolated-points.md)
if and only if $X$ does.

## Proof

The copy of $X$ is open and dense in the extension. Its isolated points
remain isolated in the extension, and conversely isolated points of the
extension in this copy are isolated in $X$. Density is therefore equivalent
in the two spaces. $\blacksquare$
