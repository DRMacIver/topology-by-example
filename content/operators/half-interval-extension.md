---
name: Half-interval extension
arity: 1
lean: "TopologyByExample.HalfIntervalExtension {arg1}"
notation: '{arg1} \cup (0, 1]'
phrase: "the half-interval extension of {arg1}"
---
## Definition

For a space $X$, the **half-interval extension** $X \cup (0, 1]$ is the disjoint union $X \sqcup (0, 1]$, where $(0, 1]$ carries its usual Euclidean subspace topology and a subset $W \subseteq X \cup (0, 1]$ is open if and only if $W \cap X$ is open in $X$, $W \cap (0, 1]$ is open in $(0, 1]$, and for every $x \in W \cap X$ there exists $\varepsilon > 0$ such that $(0, \varepsilon) \subseteq W$.

## Notes

The set $X$ is closed in $X \cup (0, 1]$, and $(0, 1]$ is open and dense. Every
half-interval extension is
[uncountable, separable and locally path connected](../theorems/half-interval-extension-basic.md),
and it is [path connected](../theorems/half-interval-extension-connected.md).

Neighbourhoods of two points of $X$ both contain an interval $(0, \varepsilon)$.
Thus $X \cup (0, 1]$ is
[not Hausdorff](../theorems/half-interval-extension-t2.md) when $X$ has at least
two points, although it is [$T_0$](../theorems/half-interval-extension-t0.md) or
[$T_1$](../theorems/half-interval-extension-t1.md) exactly when $X$ is.

The extension is
[first countable](../theorems/half-interval-extension-first-countable.md),
[second countable](../theorems/half-interval-extension-second-countable.md),
[Lindelöf](../theorems/half-interval-extension-lindelof.md),
[$\sigma$-compact](../theorems/half-interval-extension-sigma-compact.md),
[locally compact](../theorems/half-interval-extension-locally-compact.md) or
[weakly locally compact](../theorems/half-interval-extension-weakly-locally-compact.md)
exactly when $X$ has the same property. For nonempty $X$ the same holds for
[compactness](../theorems/half-interval-extension-compact.md),
[countable compactness](../theorems/half-interval-extension-countably-compact.md) and
[sequential compactness](../theorems/half-interval-extension-sequentially-compact.md).
