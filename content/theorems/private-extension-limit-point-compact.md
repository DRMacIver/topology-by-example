---
name: Limit point compactness in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: limit-point-compact
status: lean
lean: TopologyByExample.PrivateExtension.limitPointCompact_iff
---
## Statement

The [private extension](../operators/private-extension.md) is limit point compact
if and only if $X$ is limit point compact.

## Proof

Any subset containing a leaf $x_i$ has $x$ as an accumulation point.
A subset lying in $X$ has the same accumulation points as in $X$,
since every leaf is isolated. $\blacksquare$
