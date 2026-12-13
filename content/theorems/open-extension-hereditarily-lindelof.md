---
name: The hereditary Lindelöf property and open extensions
kind: transfer
operator: open-extension
rule: iff-all
property: hereditarily-lindelof
status: lean
lean: TopologyByExample.OpenExtension.lindelof_transfer
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) if and only if $X$ is hereditarily Lindelöf.

## Proof

Passage to a subspace preserves the property, since a subspace of a subspace is a subspace of the original space. Any subspace of the extension consists of a subspace of $X$ and at most one further point. Restrict an open cover to the former, choose a countable subcover there, and add one member covering the extra point if necessary. $\blacksquare$
