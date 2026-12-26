---
name: 'Local countability of a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: locally-countable
status: lean
lean: TopologyByExample.DiscreteTailExtension.locallyCountable_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [locally countable](../properties/locally-countable.md)
if and only if $X$ is.

## Proof

The projection has countable fibres. The inverse image of a countable
neighbourhood of $x$ gives a countable neighbourhood at every point
over $x$. Conversely, taking traces on the roots preserves countable
neighbourhoods. $\blacksquare$
