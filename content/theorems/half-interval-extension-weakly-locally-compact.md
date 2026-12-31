---
name: A half-interval extension is weakly locally compact iff the base space is
kind: transfer
operator: half-interval-extension
rule: iff-all
property: weakly-locally-compact
status: lean
lean: TopologyByExample.HalfIntervalExtension.weaklyLocallyCompactSpace_iff
---
## Statement

The [half-interval extension](../operators/half-interval-extension.md) $X \cup (0, 1]$ of a space $X$ is [weakly locally compact](../properties/weakly-locally-compact.md) if and only if $X$ is.

## Proof

Since $X$ is a closed subspace, it inherits weak local compactness from $X \cup (0, 1]$. Conversely, if $X$ is weakly locally compact, every point of $(0, 1]$ has a compact subinterval $[t/2, 1]$ as a neighbourhood, and around any $x \in X$ a compact neighbourhood $K$ in $X$ gives the neighbourhood $K \cup (0, 1]$ in $X \cup (0, 1]$. It is the half-interval extension of the nonempty compact space $K$, so it is [compact](half-interval-extension-compact.md). $\blacksquare$
