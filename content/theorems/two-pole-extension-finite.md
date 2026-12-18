---
name: A two-pole extension is finite iff the space is
kind: transfer
operator: two-pole-extension
rule: iff-all
property: finite
status: lean
lean: TopologyByExample.TwoPoleExtension.finite_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ is
[finite](../properties/finite.md) if and only if $X$ is finite.

## Proof

The underlying set of $S(X)$ is the disjoint union of $X$ and a two-element set, so it is
finite if and only if $X$ is finite. $\blacksquare$
