---
name: A half-interval extension is T₀ iff the base space is
kind: transfer
operator: half-interval-extension
rule: iff-all
property: t0
status: lean
lean: TopologyByExample.HalfIntervalExtension.t0Space_iff
---
## Statement

The [half-interval extension](../operators/half-interval-extension.md) $X \cup (0, 1]$ of a space $X$ is [$T_0$](../properties/t0.md) if and only if $X$ is.

## Proof

Since $X$ embeds as a subspace and [$T_0$ is hereditary](../theorems/subspace-t0.md), $X$ is $T_0$ whenever $X \cup (0, 1]$ is. Conversely, if $X$ is $T_0$, points within $X$ are separated by neighbourhoods lifted from $X$ together with $(0, 1)$, points in $(0, 1]$ lie in the open set $(0, 1]$ avoiding $X$, and distinct points of $(0, 1]$ are separated in the Euclidean topology. $\blacksquare$
