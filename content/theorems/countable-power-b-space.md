---
name: A countable power is a $B$-space iff its factor is a compact ultraconnected $B$-space
kind: transfer
operator: countable-power
clauses:
  - [~result.b-space, arg1.b-space]
  - [~result.b-space, arg1.compact]
  - [~result.b-space, arg1.ultraconnected]
  - [~arg1.b-space, ~arg1.compact, ~arg1.ultraconnected, result.b-space]
lean_proof: "⟨fun h ↦ (TopologyByExample.bSpace_countablePower_iff.mp h).1, fun h ↦ (TopologyByExample.bSpace_countablePower_iff.mp h).2.1, fun h ↦ (TopologyByExample.bSpace_countablePower_iff.mp h).2.2, fun h k l ↦ TopologyByExample.bSpace_countablePower_iff.mpr ⟨h, k, l⟩⟩"
status: lean
lean: TopologyByExample.bSpace_countablePower_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is
a [$B$-space](../properties/b-space.md) if and only if $X$ is a
[compact](../properties/compact.md),
[ultraconnected](../properties/ultraconnected.md) $B$-space.

## Proof

The assertion holds for $X=\varnothing$. Assume $X$ is nonempty
and write $\uparrow y$ for a principal upper set in the specialisation
order. In the power, $\uparrow y=\prod_i\uparrow y_i$.

Suppose the power is a $B$-space. For $x\in U$ with $U$ open in $X$,
choose an open principal upper set $\uparrow y$ inside $\pi_0^{-1}(U)$
containing the constant sequence at $x$. The open projection $\pi_0$
takes this set onto $\uparrow y_0$, an open neighbourhood of $x$ inside $U$.
Thus $X$ is a $B$-space.

Any principal upper set with nonempty interior contains a basic open
set leaving some coordinate $i$ unrestricted. Then $\uparrow y_i=X$.
This least point lies in every nonempty closed set, and any open set
containing it is the whole space. Hence $X$ is ultraconnected and compact.

Conversely, assume the three properties of $X$. The point closures
have the finite intersection property by ultraconnectedness.
Compactness gives a point $b$ in all of them, so $\uparrow b=X$.
Given a basic neighbourhood in the power, choose an open principal upper
neighbourhood in each restricted coordinate inside the given open set.
Use $\uparrow b$ elsewhere. Their product is an open principal upper
neighbourhood inside the original one. $\blacksquare$
