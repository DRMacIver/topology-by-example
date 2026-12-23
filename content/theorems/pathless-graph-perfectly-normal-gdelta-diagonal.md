---
name: "Perfectly normal graphs with pathless edges over spaces with a $G_\\delta$-diagonal"
kind: transfer
operator: pathless-graph
clauses:
  - [~arg1.perfectly-normal, ~arg1.gdelta-diagonal, result.perfectly-normal]
status: lean
lean: TopologyByExample.EdgeGraph.perfectlyNormalSpace_of_isGδ_diagonal
lean_proof: "fun h hd ↦ by let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).perfectlyNormalSpace_of_isGδ_diagonal hd"
---
## Statement

If $X$ is [perfectly normal](../properties/perfectly-normal.md) and has [a $G_\delta$-diagonal](../properties/gdelta-diagonal.md), then the [graph with pathless edges](../operators/pathless-graph.md) $P_G(X)$ is perfectly normal.

## Proof

Let $h$ be the [height on the edges](pathless-graph-height.md). It is continuous on each edge. For $U\subseteq X$ and $r>0$ let $T(U,r)$ be the tube over $U$ with bound $r$. So a point $z$ of an edge from $a$ to $b$ lies in $T(U,r)$ if and only if $a,b\in U$, or $a\in U$ and $h(z)<-r$, or $b\in U$ and $h(z)>r$. If $U$ is open, then $T(U,r)$ is open.

The graph [is normal](pathless-graph-normality.md), because $X$ is normal. It remains to show that every open set $O$ of the graph is a countable union of closed sets.

*The points of the edges.* We show that there are closed sets $F_0,F_1,\dots$ of the graph that contain no vertices and whose union contains all points of edges. Let $D_0,D_1,\dots$ be open subsets of $X\times X$ whose intersection is the diagonal. For each $n$ and each $x\in X$ choose an open neighbourhood $U_{n,x}$ of $x$ with $U_{n,x}\times U_{n,x}\subseteq D_n$. For $n,m\in\mathbb N$ the set
$$W_{n,m}=\bigcup_{x\in X}T(U_{n,x},m+1)$$
is open and contains all vertices. Let $z$ be a point of an edge from $a$ to $b$. As $a\ne b$, there is an $n$ with $(a,b)\notin D_n$. Choose $m\ge|h(z)|$. No set $U_{n,x}$ contains both $a$ and $b$, and $-(m+1)\le h(z)\le m+1$. So $z\notin W_{n,m}$. Hence the complements of the sets $W_{n,m}$ have the required properties.

*The open set $O$.* The set of vertices is [a closed copy of $X$](pathless-graph-separation.md). The vertices in $O$ form an open subset of this perfectly normal space. So they form a countable union of closed sets of the graph.

For each edge $e$, the open subset $O\cap e$ of the metrizable space $e$ is the union of sets $K_{e,0},K_{e,1},\dots$ that are closed in $e$. For $n,k\in\mathbb N$ let
$$L_{n,k}=F_n\cap\bigcup_e K_{e,k}.$$
This set is closed. Its complement is the union of the complement of $F_n$ and of the sets $e\setminus K_{e,k}$, because $F_n$ contains no vertices, and these sets are open since the edges are open in the graph. The sets $L_{n,k}$ are contained in $O$, and every point of $O$ on an edge lies in one of them. So $O$ is a countable union of closed sets. $\blacksquare$
