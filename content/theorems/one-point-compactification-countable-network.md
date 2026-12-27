---
name: "Countable networks at infinity"
kind: transfer
operator: one-point-compactification
rule: iff-all
property: countable-network
status: lean
lean: TopologyByExample.Cardinals.onePoint_countableNetwork
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md)
$X^*$ has a [countable network](../properties/countable-network.md)
if and only if $X$ does.

## Proof

A network on $X^*$ restricts to one on $X$. In the other direction
add the singleton at infinity to a network on $X$. $\blacksquare$
