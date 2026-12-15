---
name: A closed-point wedge with a nontrivial ultraconnected right summand that has an isolated point has an isolated point
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.ultraconnected, ~arg2.has-isolated-point, result.has-isolated-point]
conditions: [arg2.nontrivial]
status: lean
lean: TopologyByExample.SatX2.Wedge.hasIsolatedPoint_wedge_of_ultraconnected
lean_proof: "fun hX hY hU hI ↦ by let := hX; let := hY; let := hU; exact TopologyByExample.SatX2.Wedge.hasIsolatedPoint_wedge_of_ultraconnected hI"
---
## Statement

Let $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md), and let $Y$ be [ultraconnected](../properties/ultraconnected.md) with at least two points. If $Y$ [has an isolated point](../properties/has-isolated-point.md), then so does the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$.

## Proof

Let $y_0$ be the closed point of $Y$ at which the wedge is formed and let $\{y\}$ be open in $Y$. In an ultraconnected space a closed point lies in the closure of every point, so every open set containing $y_0$ contains all of $Y$. If $y = y_0$, the open set $\{y_0\}$ would be all of $Y$, contradicting that $Y$ has two points. So $y \ne y_0$, and the open set $\{y\}$ of $Y$ avoids $y_0$; its image in $X \vee Y$ is then open, and it is a singleton. $\blacksquare$
