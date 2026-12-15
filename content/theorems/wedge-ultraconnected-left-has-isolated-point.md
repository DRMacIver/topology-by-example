---
name: A closed-point wedge with a nontrivial ultraconnected left summand that has an isolated point has an isolated point
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.ultraconnected, ~arg1.has-isolated-point, result.has-isolated-point]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.SatX2.Wedge.hasIsolatedPoint_wedge_of_ultraconnected_left
lean_proof: "fun hX hY hU hI ↦ by let := hX; let := hY; let := hU; exact TopologyByExample.SatX2.Wedge.hasIsolatedPoint_wedge_of_ultraconnected_left hI"
---
## Statement

Let $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md), and let $X$ be [ultraconnected](../properties/ultraconnected.md) with at least two points. If $X$ [has an isolated point](../properties/has-isolated-point.md), then so does the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$.

## Proof

As for the right summand: the closed point $x_0$ of $X$ at which the wedge is formed lies in the closure of every point of $X$, so an open set containing $x_0$ is all of $X$. An isolated point $x$ of $X$ is therefore different from $x_0$, since $X$ has two points, and the singleton $\{x\}$ stays open in the wedge. $\blacksquare$
