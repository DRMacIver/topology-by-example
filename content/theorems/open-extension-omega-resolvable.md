---
name: "ω-resolvability of an open extension"
kind: transfer
operator: open-extension
rule: iff-all
property: omega-resolvable
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.omegaResolvable_iff
---
## Statement

For nonempty $X$, the [open extension](../operators/open-extension.md)
of $X$ is [ω-resolvable](../properties/omega-resolvable.md) if and only if $X$ is.

## Proof

The original space is an open dense subspace of the extension,
so use the [open inclusion](open-map-omega-resolvable-preimage.md)
in one direction and [density](dense-injection-omega-resolvable.md)
in the other. $\blacksquare$
