---
name: Graphs with Bernstein edges are not pseudocompact
kind: transfer
operator: bernstein-graph
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~result.pseudocompact]
status: lean
lean: TopologyByExample.DenseBernsteinGraph.not_pseudocompactSpace
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.DenseBernsteinGraph.not_pseudocompactSpace"
---
## Statement

If $X$ is a $T_1$ space with more than one point, then the [graph with Bernstein edges](../operators/bernstein-graph.md) $G_B(X)$ is not [pseudocompact](../properties/pseudocompact.md).

## Proof

The chosen dense set has two distinct points $a$ and $b$, since $X$ is $T_1$ and has more than one point. For $n\in\mathbb N$ let $e_n$ be the $n$th edge from $a$ to $b$. For a point $z$ of an edge let $h(z)$ be its first coordinate. Let $F(z)=n\max(0,1-|h(z)|)$ for $z\in e_n$, and let $F$ be $0$ at all other points. This function is continuous on each edge. Let $x$ be a vertex. It has an open neighbourhood $U$ in $X$ that does not contain both $a$ and $b$. So the tube over $U$ with bound $1$ contains only points of the edges $e_n$ with $|h|>1$, and $F$ vanishes on it. So $F$ is continuous. It takes the value $n$ at the points of $e_n$ with $h=0$, and so it is unbounded. $\blacksquare$
