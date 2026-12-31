---
name: Basic properties of a half-interval extension
kind: transfer
operator: half-interval-extension
clauses:
  - [~result.finite]
  - [~result.countable]
  - [result.separable]
  - [result.locally-connected]
  - [result.locally-path-connected]
status: lean
lean: TopologyByExample.HalfIntervalExtension.separableSpace
lean_proof: "⟨TopologyByExample.HalfIntervalExtension.not_finite, TopologyByExample.HalfIntervalExtension.not_countable, TopologyByExample.HalfIntervalExtension.separableSpace, TopologyByExample.HalfIntervalExtension.locallyConnectedSpace, TopologyByExample.HalfIntervalExtension.locallyPathConnectedSpace⟩"
---
## Statement

For any space $X$, the [half-interval extension](../operators/half-interval-extension.md) $X \cup (0, 1]$ is infinite, uncountable, [separable](../properties/separable.md), [locally connected](../properties/locally-connected.md) and [locally path connected](../properties/locally-path-connected.md).

## Proof

The attached Euclidean interval $(0, 1]$ embeds as an open dense subset, which makes the whole space uncountable (hence infinite) and separable via the rationals in $(0, 1]$. Around any point of $(0, 1]$, small open subintervals provide a path-connected neighbourhood base. Around any point $x \in X$, a basic open neighbourhood $U \cup (0, \varepsilon)$ is path connected because each $y \in U$ joins continuously to points near $0$ along $t \mapsto t$ with value $y$ at $0$, and $(0, \varepsilon)$ is an interval. $\blacksquare$
