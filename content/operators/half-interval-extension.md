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

The space $X$ embeds as a closed subspace and $(0, 1]$ sits inside $X \cup (0, 1]$ as a dense open subspace, so every half-interval extension is [separable](../theorems/half-interval-extension-basic.md), [locally connected](../theorems/half-interval-extension-basic.md), [locally path connected](../theorems/half-interval-extension-basic.md), infinite, and uncountable. Whenever $X$ is nonempty, $X \cup (0, 1]$ is [path connected](../theorems/half-interval-extension-connected.md) and not totally disconnected.

Because every point $x \in X$ has arbitrary intervals $(0, \varepsilon)$ inside each of its neighbourhoods, any two points of $X$ share every neighbourhood of their attached ray, so $X \cup (0, 1]$ is [not Hausdorff](../theorems/half-interval-extension-t2.md) whenever $X$ has at least two points, while preserving [$T_0$](../theorems/half-interval-extension-t0.md) and [$T_1$](../theorems/half-interval-extension-t1.md). Meanwhile $X \cup (0, 1]$ is [first countable](../theorems/half-interval-extension-first-countable.md), [second countable](../theorems/half-interval-extension-second-countable.md), [Lindelöf](../theorems/half-interval-extension-lindelof.md), [$\sigma$-compact](../theorems/half-interval-extension-sigma-compact.md), [locally compact](../theorems/half-interval-extension-locally-compact.md), [weakly locally compact](../theorems/half-interval-extension-weakly-locally-compact.md), [compact](../theorems/half-interval-extension-compact.md), [countably compact](../theorems/half-interval-extension-countably-compact.md) or [sequentially compact](../theorems/half-interval-extension-sequentially-compact.md) exactly when $X$ has the corresponding property (with nonemptiness assumed for compactness, countable compactness and sequential compactness). $\blacksquare$
