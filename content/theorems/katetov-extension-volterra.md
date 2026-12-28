---
name: The Volterra property of the Katětov extension
kind: transfer
operator: katetov-extension
rule: iff-all
property: volterra
status: lean
lean: TopologyByExample.KatetovExtension.volterra_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$
is [Volterra](../properties/volterra.md)
if and only if $X$ is.

## Proof

The original copy is [dense](katetov-extension-dense.md) and
[open](katetov-extension-embedding.md). Apply the
[dense open subspace criterion](dense-open-subspace-volterra.md). $\blacksquare$
