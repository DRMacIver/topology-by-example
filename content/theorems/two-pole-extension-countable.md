---
name: A two-pole extension is countable iff the space is
kind: transfer
operator: two-pole-extension
rule: iff-all
property: countable
status: lean
lean: TopologyByExample.TwoPoleExtension.countable_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ is
[countable](../properties/countable.md) if and only if $X$ is countable.

## Proof

The underlying set of $S(X)$ is the disjoint union of $X$ and a two-element set, so it is
countable if and only if $X$ is countable. $\blacksquare$
