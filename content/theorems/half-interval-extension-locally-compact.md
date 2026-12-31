---
name: A half-interval extension is locally compact iff the base space is
kind: transfer
operator: half-interval-extension
rule: iff-all
property: locally-compact
status: lean
lean: TopologyByExample.HalfIntervalExtension.locallyCompactSpace_iff
---
## Statement

The [half-interval extension](../operators/half-interval-extension.md) $X \cup (0, 1]$ of a space $X$ is [locally compact](../properties/locally-compact.md) if and only if $X$ is.

## Proof

As a closed subspace, $X$ inherits local compactness from $X \cup (0, 1]$. Conversely, if $X$ is locally compact, points of $(0, 1]$ retain their Euclidean compact neighbourhood bases, while inside any basic open neighbourhood $U \cup (0, \varepsilon)$ of $x \in X$ a compact neighbourhood $K \subseteq U$ of $x$ in $X$ yields the compact neighbourhood $K \cup (0, \delta]$ inside $U \cup (0, \varepsilon)$ for $0 < \delta < \min(\varepsilon, 1)$. $\blacksquare$
