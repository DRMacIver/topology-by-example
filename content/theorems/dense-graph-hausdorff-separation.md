---
name: Separation of points in graphs on dense sets
kind: transfer
operator: dense-graph
clauses:
  - [~arg1.t2, result.t2]
  - [~result.t2, arg1.t2]
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~arg1.t1, ~arg1.functionally-hausdorff, result.functionally-hausdorff]
  - [~result.functionally-hausdorff, arg1.functionally-hausdorff]
status: lean
lean: TopologyByExample.EdgeGraph.t2Space
lean_proof: "⟨(fun h ↦ by let := h; exact (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).t2Space), (fun h ↦ by let := h; exact (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.isEmbedding.t2Space), (fun h ↦ by let := h; exact (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).t25Space), (fun h ↦ by let := h; exact T25Space.of_injective_continuous (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.injective (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.continuous), (fun h1 h ↦ by let := h1; let := h; exact (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).functionallyHausdorffSpace), (fun h ↦ by let := h; exact TopologyByExample.FunctionallyHausdorffSpace.of_injective_continuous (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.injective (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.continuous)⟩"
---
## Statement

The [graph on a dense set](../operators/dense-graph.md) $G(X)$ is [Hausdorff](../properties/t2.md), [Urysohn](../properties/urysohn.md) or [functionally Hausdorff](../properties/functionally-hausdorff.md) if and only if $X$ is.

## Proof

The space $X$ is [a subspace of $G(X)$](dense-graph-separation.md), and all three properties pass to subspaces. Now let $X$ have one of the properties. Then $X$ is $T_1$, and so is $G(X)$.

Let $S\subseteq X$ be the chosen dense set. For a point $z$ of an edge let $h(z)\in\mathbb R$ be its coordinate. Let $T(U,r)$ be the tube over $U$ with bound $r$. So a point $z$ of an edge from $a$ to $b$ lies in $T(U,r)$ if and only if $a,b\in U$, or $a\in U$ and $h(z)<-r$, or $b\in U$ and $h(z)>r$.

*A point $z$ of an edge $e$ and another point $w$.* Choose a continuous function $f\colon e\to[0,1]$ with $f(z)=1$ and $f(w)=0$ if $w\in e$, that vanishes where $|h-h(z)|\ge1$. Extend it by $0$ to $G(X)$. The points of $e$ with $|h-h(z)|\le1$ form [a closed set in $G(X)$](dense-graph-separation.md), so the extension is continuous. It separates $z$ from $w$. The preimages of disjoint closed neighbourhoods of $0$ and $1$ are disjoint closed neighbourhoods of $w$ and $z$.

*Two vertices $x\ne y$ in the first two cases.* If $U$ and $V$ are disjoint sets, then $T(U,1)$ and $T(V,1)$ are disjoint: an edge that meets both tubes has one end in $U$ and the other in $V$. Of such an edge one tube contains only points with $h<-1$ and the other only points with $h>1$. This settles the Hausdorff case. If $X$ is Urysohn, choose open sets $U\ni x$ and $V\ni y$ with disjoint closures. The closure of $T(U,2)$ is contained in $T(\overline U,1)$. Indeed, a vertex in this closure lies in $\overline U$. The edges are open, so a point $z$ of an edge from $a$ to $b$ in the closure satisfies $a,b\in U$, or $a\in U$ and $h(z)\le-2$, or $b\in U$ and $h(z)\ge2$. The same holds for $V$. So $T(U,2)$ and $T(V,2)$ have disjoint closures.

*Two vertices $x\ne y$ in the third case.* There is a continuous $f\colon X\to\mathbb R$ with $f(x)\ne f(y)$. Let $z$ be a point of an edge from $a$ to $b$. Put $F(z)=f(a)$ if $h(z)\le-1$ and $F(z)=f(b)$ if $h(z)\ge1$. For $-1\le h(z)\le0$ let $F(z)$ change linearly with $h(z)$ from $f(a)$ to $m=\min(f(a),f(b))$, and for $0\le h(z)\le1$ from $m$ to $f(b)$. Put $F=f$ on $X$. Then $F$ is continuous on each edge. If $U$ is open in $X$ and $f(U)$ is contained in an interval $J$, then $F(T(U,1))\subseteq J$. So $F$ is continuous at the vertices, and it separates $x$ from $y$. $\blacksquare$
