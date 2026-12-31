---
name: A half-interval extension is σ-compact iff the base space is
kind: transfer
operator: half-interval-extension
rule: iff-all
property: sigma-compact
status: lean
lean: TopologyByExample.HalfIntervalExtension.sigmaCompactSpace_iff
---
## Statement

The [half-interval extension](../operators/half-interval-extension.md) $X \cup (0, 1]$ of a space $X$ is [$\sigma$-compact](../properties/sigma-compact.md) if and only if $X$ is.

## Proof

If $X \cup (0, 1]$ is $\sigma$-compact, its closed subspace $X$ is also $\sigma$-compact. Conversely, $(0, 1] = \bigcup_{n \in \mathbb{N}} [1/(n+1), 1]$ is $\sigma$-compact and maps continuously into $X \cup (0, 1]$, so $X \cup (0, 1]$ is $\sigma$-compact whenever $X$ is. $\blacksquare$
