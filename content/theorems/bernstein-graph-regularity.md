---
name: Regularity properties of graphs with Bernstein edges
kind: transfer
operator: bernstein-graph
clauses:
  - [~arg1.t1, ~arg1.completely-regular, result.completely-regular]
  - [~result.completely-regular, arg1.completely-regular]
  - [~result.regular, arg1.regular]
  - [~arg1.t1, ~arg1.semiregular, result.semiregular]
status: lean
lean: TopologyByExample.EdgeGraph.completelyRegularSpace
lean_proof: "⟨(fun h1 h ↦ by let := h1; let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).completelyRegularSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.isInducing.completelyRegularSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.isInducing.regularSpace), (fun h1 h ↦ by let := h1; let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).semiregularSpace)⟩"
---
## Statement

If the [graph with Bernstein edges](../operators/bernstein-graph.md) $G_B(X)$ is [regular](../properties/regular.md) or [completely regular](../properties/completely-regular.md), then so is $X$. If $X$ is a completely regular $T_1$ space, then $G_B(X)$ is completely regular. If $X$ is a [semiregular](../properties/semiregular.md) $T_1$ space, then $G_B(X)$ is semiregular.

## Proof

The space $X$ is [a subspace of $G_B(X)$](bernstein-graph-separation.md), and regularity and complete regularity pass to subspaces. Now let $X$ be $T_1$.

Let $S\subseteq X$ be the chosen dense set. For a point $z=(t,s)$ of an edge put $h(z)=t$. Let $T(U,r)$ be the tube over $U$ with bound $r$. So a point $z$ of an edge from $a$ to $b$ lies in $T(U,r)$ if and only if $a,b\in U$, or $a\in U$ and $h(z)<-r$, or $b\in U$ and $h(z)>r$.

*Complete regularity.* Let $W$ be an open neighbourhood of a point of $G_B(X)$. We need a continuous function with values in $[0,1]$ that is $1$ at the point and $0$ outside $W$.

If the point is a point $z$ of an edge $e$, take a continuous $f\colon e\to[0,1]$ with $f(z)=1$ that vanishes outside $W$ and where $|h-h(z)|\ge1$, and extend it by $0$. The extension is continuous, since the points of $e$ with $|h-h(z)|\le1$ form [a closed set in $G_B(X)$](bernstein-graph-separation.md).

If it is a vertex $x$, there are an open set $U\ni x$ and $r>0$ with $T(U,r)\subseteq W$, and there is a continuous $f\colon X\to[0,1]$ with $f(x)=1$ that vanishes outside $U$. Put $F=f$ on $X$. Let $z$ be a point of an edge from $a$ to $b$ and let $m=\min(f(a),f(b))$. Put $F(z)=f(a)$ if $h(z)\le-r-1$, let $F(z)$ change linearly with $h(z)$ from $f(a)$ to $m$ for $-r-1\le h(z)\le-r$, put $F(z)=m$ if $|h(z)|\le r$, and define $F(z)$ in the same way with $b$ in place of $a$ for $h(z)\ge r$. Then $F$ is continuous on each edge. If $V$ is open in $X$ and $f(V)$ is contained in an interval $J$, then $F(T(V,r+1))\subseteq J$. So $F$ is continuous at the vertices. If a point $z$ of an edge does not lie in $T(U,r)$, then $F(z)=0$. For then at most one of $a,b$ lies in $U$, so $m=0$. If this end is $a$, then $h(z)\ge-r$, and so $F(z)$ is $m$ or lies between $m$ and $f(b)=0$. The argument for $b$ is the same, and it is clear if neither end lies in $U$. So $F$ vanishes outside $W$.

*Semiregularity.* It is enough to find, for each open neighbourhood $W$ of a point, an open neighbourhood $O$ of it such that the interior of $\overline O$ is contained in $W$. For a point $z$ of an edge $e$, take a closed neighbourhood $K$ of $z$ in $e$ with $K\subseteq W$ on which $|h-h(z)|\le1$. It is closed in $G_B(X)$, and its interior in $e$ serves as $O$.

Let $x$ be a vertex. Take $U\ni x$ open and $r>0$ with $T(U,r)\subseteq W$, and an open set $V\ni x$ such that the interior of $\overline V$ is contained in $U$. Let $O=T(V,r+1)$. A vertex in the closure of $O$ lies in $\overline V$, so a vertex in the interior of $\overline O$ lies in the interior of $\overline V$ and hence in $U$. Let $z\in\overline O$ be a point of an edge $e$ from $a$ to $b$. Since $e$ is open, $z$ lies in the closure of $O\cap e$. So $a,b\in V$, or $a\in V$ and $h(z)\le-r-1$, or $b\in V$ and $h(z)\ge r+1$. As $V\subseteq U$, it follows that $z\in T(U,r)$. $\blacksquare$
