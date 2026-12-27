---
name: 'Countability of a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: countable
status: lean
lean: TopologyByExample.DiscreteTailExtension.countable_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [countable](../properties/countable.md) if and only if $X$ is.

## Proof

The roots form a copy of $X$. If $X$ is countable, so is every row,
and the extension is a countable union of countable sets. $\blacksquare$
