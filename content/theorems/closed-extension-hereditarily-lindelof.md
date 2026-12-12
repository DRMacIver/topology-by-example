---
name: The hereditary Lindelöf property and closed extensions
kind: transfer
operator: closed-extension
rule: iff-all
property: hereditarily-lindelof
status: lean
lean: TopologyByExample.ClosedExtension.lindelof_transfer
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) if and only if $X$ is hereditarily Lindelöf.

## Proof

Passage to a subspace preserves the property, since a subspace of a subspace is a subspace of the original space. Any subspace of the extension consists of a subspace of $X$ and at most one further point. Restrict an open cover to the former, choose a countable subcover there, and add one member covering the extra point if necessary. $\blacksquare$
