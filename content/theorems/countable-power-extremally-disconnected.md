---
name: A countable power is extremally disconnected iff its factor is hyperconnected
kind: transfer
operator: countable-power
clauses:
  - [~result.extremally-disconnected, arg1.hyperconnected]
  - [~arg1.hyperconnected, result.extremally-disconnected]
lean_proof: "⟨TopologyByExample.extremallyDisconnected_countablePower_iff.mp, TopologyByExample.extremallyDisconnected_countablePower_iff.mpr⟩"
status: lean
lean: TopologyByExample.extremallyDisconnected_countablePower_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is
[extremally disconnected](../properties/extremally-disconnected.md)
if and only if $X$ is [hyperconnected](../properties/hyperconnected.md).

## Proof

If $X$ is hyperconnected, so is [its power](countable-power-hyperconnected.md),
which is therefore [extremally disconnected](hyperconnected-implies-extremally-disconnected.md).

Otherwise take disjoint open sets $U,V$ containing $a,b$ respectively.
For $W=U,V$ put
$$
A_W=\bigcup_{n\in\mathbb N}
\{x : x_i\in U\ (i<n),\ x_n\in V,\ x_{n+1}\in W\}.
$$
These sets are open. They are disjoint since the first visit to $V$
determines $n$, and the conditions on the next coordinate are incompatible.
Both closures contain the constant sequence at $a$. In any basic
neighbourhood of this sequence choose $n$ beyond the restricted coordinates
and change the $n$th entry to $b$. Leaving the next entry at $a$ gives
a point of $A_U$, while changing it to $b$ gives a point of $A_V$.
In an extremally disconnected space the closure of $A_U$ would be open
and disjoint from $A_V$, hence disjoint from its closure as well. $\blacksquare$
