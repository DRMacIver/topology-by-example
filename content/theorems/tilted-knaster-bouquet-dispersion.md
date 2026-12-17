---
name: Dispersion and category of tilted Knaster–Kuratowski bouquets
kind: transfer
operator: tilted-knaster-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.has-dispersion-point]
  - [~result.second-category]
status: lean
lean: TopologyByExample.TiltedKnasterBouquet.hasDispersionPoint
lean_proof: "⟨fun _ ↦ inferInstance, fun h ↦ h TopologyByExample.TiltedKnasterBouquet.isMeagre⟩"
---
## Statement

For a nonempty space $X$, the [tilted Knaster–Kuratowski bouquet](../operators/tilted-knaster-bouquet.md)
is [meagre](../properties/second-category.md). If $X$ is
[totally disconnected](../properties/totally-disconnected.md), the common apex is a
[dispersion point](../properties/has-dispersion-point.md).

## Proof

The bouquet is the union of the connected sheets $B_K(X)$ over all $q \in \mathbb{Q} \cap [0, 1]$,
all sharing the apex $(a, 0)$, so it is connected. Every connected subset missing $(a, 0)$ projects
to a singleton in $B_K(X) \setminus \{a\}$ because $a$ is a dispersion point of $B_K(X)$. Over an
open petal point the slope $y_2 / h(y_1)$ maps continuously into $\mathbb{Q}$ and is therefore
constant, so $(a, 0)$ is a dispersion point.

Each rational sheet $F_q = \{(y, t) : t = q \cdot h(y)\}$ is closed and has empty interior: near
the apex or any base point every neighbourhood meets another sheet over interior petal points,
and at an interior petal point changing $q$ by a small rational step leaves $F_q$. Thus the
bouquet is a countable union of closed nowhere dense sets. $\blacksquare$
