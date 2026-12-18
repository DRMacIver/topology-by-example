---
name: A crowded hyperconnected T₀ summand prevents semiregularity of a wedge
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.hyperconnected, ~arg1.t0, ~result.semiregular, arg1.has-isolated-point]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.hyperconnected, ~arg2.t0, ~result.semiregular, arg2.has-isolated-point]
status: lean
lean: TopologyByExample.ClosedPointWedge.not_semiregular_left
lean_proof: >-
  ⟨fun hX hY hp ht hs ↦ by
    let := hX; let := hY; let := hp; let := ht
    exact Classical.byContradiction fun hi ↦
      TopologyByExample.ClosedPointWedge.not_semiregular_left hi hs,
  fun hX hY hp ht hs ↦ by
    let := hX; let := hY; let := hp; let := ht
    exact Classical.byContradiction fun hi ↦
      TopologyByExample.ClosedPointWedge.not_semiregular_right hi hs⟩
---
## Statement

Let $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md).
If either summand is [hyperconnected](../properties/hyperconnected.md)
and [$T_0$](../properties/t0.md) with no [isolated point](../properties/has-isolated-point.md),
then their [closed-point wedge sum](../operators/wedge.md) is not
[semiregular](../properties/semiregular.md).

## Proof

Suppose $X$ is such a summand and let $x_0$ be its point of attachment.
The open set $A=X\setminus\{x_0\}$ contains at least two points, since
otherwise $X$ would be a singleton or $A$ an open singleton.

Every regular open set $V$ of the wedge meeting $A$ has nonempty open
trace on $X$. This trace is dense in $X$ by hyperconnectedness, so
$\overline V$ contains $X$. Since $A$ is open in the wedge, it lies in
$\operatorname{int}\overline V=V$. Thus regular open sets cannot distinguish
any two points of $A$, although open sets can because $X$ is a $T_0$
subspace. The same argument applies to $Y$. $\blacksquare$
