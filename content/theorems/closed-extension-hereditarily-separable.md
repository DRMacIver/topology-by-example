---
name: Hereditary separability and closed extensions
kind: transfer
operator: closed-extension
rule: iff-all
property: hereditarily-separable
status: lean
lean: TopologyByExample.ClosedExtension.separable_transfer
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ is [hereditarily separable](../properties/hereditarily-separable.md) if and only if $X$ is hereditarily separable.

## Proof

Passage to a subspace preserves the property, since a subspace of a subspace is a subspace of the original space. Conversely, for any subspace $S$ of the extension take a countable dense subset of $S\cap X$ and add the new point if it belongs to $S$. Every nonempty relatively open subset of $S$ meets the resulting countable set. $\blacksquare$
