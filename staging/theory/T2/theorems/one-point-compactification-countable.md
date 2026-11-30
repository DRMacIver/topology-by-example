---
name: A one-point compactification is countable iff the space is
kind: transfer
operator: one-point-compactification
rule: iff-all
property: countable
status: lean
lean: TopologyByExample.countable_onePoint_iff
---
## Statement

$X^*$ is [countable](../properties/countable.md) if and only if $X$ is countable.

## Proof

*If $X$ is countable.* Then $X^* = X \cup \{\infty\}$ is countable.

*If $X^*$ is countable.* Then its subset $X$ is countable. $\blacksquare$
