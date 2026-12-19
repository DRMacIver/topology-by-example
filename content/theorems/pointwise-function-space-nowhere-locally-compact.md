---
name: An unused coordinate obstructs compact neighbourhoods
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.completely-regular, ~arg1.t1, ~arg2.path-connected, arg1.finite, arg2.compact, result.nowhere-locally-compact]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.finite_or_compact_or_nowhereLocallyCompact
---
## Statement

Let $X$ be an infinite [completely regular](../properties/completely-regular.md)
[$T_1$](../properties/t1.md) space and $Y$ a noncompact
[path connected](../properties/path-connected.md) space. Then $C_p(X,Y)$
is [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Suppose a compact set $K$ contains a basic neighbourhood of $f$, restricting
coordinates in the finite set $F$. Choose $x\in X\setminus F$. For every
$b\in Y$, [finite interpolation](pointwise-function-space-interpolation.md)
inside the open set $X\setminus\{x\}$ gives a continuous function agreeing
with $f$ on $F$ and taking the value $b$ at $x$. It belongs to $K$.
Thus continuous evaluation at $x$ maps $K$ onto $Y$, contradicting
noncompactness. $\blacksquare$
