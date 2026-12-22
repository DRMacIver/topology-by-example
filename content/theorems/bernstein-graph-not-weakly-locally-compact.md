---
name: Graphs with Bernstein edges are not weakly locally compact
kind: transfer
operator: bernstein-graph
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~result.weakly-locally-compact]
status: lean
lean: TopologyByExample.DenseBernsteinGraph.not_weaklyLocallyCompactSpace
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.DenseBernsteinGraph.not_weaklyLocallyCompactSpace"
---
## Statement

If $X$ is a $T_1$ space with more than one point, then the [graph with Bernstein edges](../operators/bernstein-graph.md) $G_B(X)$ is not [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

The chosen dense set has two distinct points $a$ and $b$, since $X$ is $T_1$ and has more than one point. For $n\in\mathbb N$ let $e_n$ be the $n$th edge from $a$ to $b$. For a point $z$ of an edge let $h(z)$ be its first coordinate. Suppose that $a$ has a compact neighbourhood $K$. It contains a tube over an open set $U\ni a$ with some bound $r>0$. Let $c=r+1$. Let $F(z)=n\max(0,1-|h(z)+c|)$ for $z\in e_n$, and let $F$ be $0$ at all other points. This function is continuous on each edge. A vertex $x$ has an open neighbourhood in $X$ that does not contain both $a$ and $b$, and $F$ vanishes on the tube over it with bound $c+1$. So $F$ is continuous. Since $B$ meets every vertical line, each edge $e_n$ has points with $h=-c<-r$. They lie in $K$, and $F$ takes the value $n$ there. So $F$ is unbounded on the compact set $K$, a contradiction. $\blacksquare$
