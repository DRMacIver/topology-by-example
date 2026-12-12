---
name: A countable power is a $C$-space iff its factor is a compact ultraconnected $C$-space
kind: transfer
operator: countable-power
clauses:
  - [~result.c-space, arg1.c-space]
  - [~result.c-space, arg1.compact]
  - [~result.c-space, arg1.ultraconnected]
  - [~arg1.c-space, ~arg1.compact, ~arg1.ultraconnected, result.c-space]
lean_proof: "⟨fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).1, fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).2.1, fun h ↦ (TopologyByExample.cSpace_countablePower_iff.mp h).2.2, fun h k l ↦ TopologyByExample.cSpace_countablePower_iff.mpr ⟨h, k, l⟩⟩"
status: lean
lean: TopologyByExample.cSpace_countablePower_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is
a [$C$-space](../properties/c-space.md) if and only if $X$ is a
[compact](../properties/compact.md),
[ultraconnected](../properties/ultraconnected.md) $C$-space.

## Proof

The assertion holds for $X=\varnothing$. Assume $X$ is nonempty
and write $\uparrow y$ for a principal upper set in the specialisation
order. In the power, $\uparrow y=\prod_i\uparrow y_i$.

Suppose the power is a $C$-space. For $x\in U$ with $U$ open in $X$,
choose a principal upper set $\uparrow y$ inside $\pi_0^{-1}(U)$
whose interior contains the constant sequence at $x$. The open projection $\pi_0$
takes this set onto $\uparrow y_0$, a neighbourhood of $x$ inside $U$.
Thus $X$ is a $C$-space.

Any principal upper set with nonempty interior contains a basic open
set leaving some coordinate $i$ unrestricted. Then $\uparrow y_i=X$.
This least point lies in every nonempty closed set, and any open set
containing it is the whole space. Hence $X$ is ultraconnected and compact.

Conversely, assume the three properties of $X$. The point closures
have the finite intersection property by ultraconnectedness.
Compactness gives a point $b$ in all of them, so $\uparrow b=X$.
Given a basic neighbourhood in the power, choose a principal upper
neighbourhood in each restricted coordinate inside the given open set.
Use $\uparrow b$ elsewhere. Their product is a principal upper
neighbourhood inside the original one. $\blacksquare$
