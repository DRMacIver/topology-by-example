---
name: Half-interval extensions are uncountable, separable and locally path connected
kind: transfer
operator: half-interval-extension
clauses:
  - [~result.finite]
  - [~result.countable]
  - [result.separable]
  - [result.locally-connected]
  - [result.locally-path-connected]
status: lean
lean: TopologyByExample.HalfIntervalExtension.basic_properties
lean_proof: "⟨TopologyByExample.HalfIntervalExtension.not_finite, TopologyByExample.HalfIntervalExtension.not_countable, TopologyByExample.HalfIntervalExtension.separableSpace, TopologyByExample.HalfIntervalExtension.locallyConnectedSpace, TopologyByExample.HalfIntervalExtension.locallyPathConnectedSpace⟩"
---
## Statement

For any space $X$, the [half-interval extension](../operators/half-interval-extension.md) $X \cup (0, 1]$ is infinite, uncountable, [separable](../properties/separable.md), [locally connected](../properties/locally-connected.md) and [locally path connected](../properties/locally-path-connected.md).

## Proof

The attached Euclidean interval $(0, 1]$ embeds as an open dense subset, which makes the whole space uncountable (hence infinite) and separable via the rationals in $(0, 1]$. Around any point of $(0, 1]$, small open subintervals provide a path-connected neighbourhood base. Around any point $x \in X$, a basic open neighbourhood $U \cup (0, \varepsilon)$ is path connected. Indeed, for $y \in U$ and $0<s<\varepsilon$ the map sending $0$ to $y$ and $t \in (0, s]$ to $t$ is a path from $y$ to $s$, and any two points of $(0, \varepsilon)$ are joined within this interval. $\blacksquare$
