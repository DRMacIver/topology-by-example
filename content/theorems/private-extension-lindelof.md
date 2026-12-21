---
name: Lindelöfness in private extensions
kind: transfer
operator: private-extension
rule: iff-all
property: lindelof
status: lean
lean: TopologyByExample.PrivateExtension.lindelof_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$
is [Lindelöf](../properties/lindelof.md) if and only if $X$ is.

## Proof

If $X$ is Lindelöf, any open cover of the extension
has a countable subfamily covering the original copy of $X$.
Every open set containing an original point contains both its
leaves, so this subfamily covers the extension.

Conversely, projection is continuous and onto, so Lindelöfness
passes to $X$. $\blacksquare$
