---
name: 'The Volterra property is unchanged by open extension'
kind: transfer
operator: open-extension
rule: iff-all
property: volterra
status: lean
lean: TopologyByExample.OpenExtension.volterra_iff
---
## Statement

The [open extension](../operators/open-extension.md) of $X$ is
[Volterra](../properties/volterra.md) if and only if $X$ is Volterra.

## Proof

If $X$ is nonempty, it is a [dense open subspace](dense-open-subspace-volterra.md)
of the extension. If $X$ is empty, the extension is a singleton.
Both spaces are then Volterra. $\blacksquare$
