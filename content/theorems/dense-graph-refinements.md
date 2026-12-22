---
name: Point-finite and locally finite refinements in graphs on dense sets
kind: transfer
operator: dense-graph
clauses:
  - [~arg1.metacompact, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
  - [~arg1.countably-paracompact, result.countably-paracompact]
  - [~result.countably-paracompact, arg1.countably-paracompact]
  - [~arg1.paracompact, result.paracompact]
  - [~result.paracompact, arg1.paracompact]
status: lean
lean: TopologyByExample.EdgeGraph.metacompactSpace
lean_proof: "⟨(fun h ↦ by let := h; exact (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).metacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.metacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).countablyMetacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.countablyMetacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).countablyParacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.countablyParacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).paracompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.paracompactSpace)⟩"
---
## Statement

The [graph on a dense set](../operators/dense-graph.md) $G(X)$ is [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md), [paracompact](../properties/paracompact.md) or [countably paracompact](../properties/countably-paracompact.md) if and only if $X$ is.

## Proof

The vertices form [a closed copy of $X$](dense-graph-separation.md) in $G(X)$. Closed subspaces inherit [metacompactness](closed-subspace-metacompact.md), [countable metacompactness](closed-subspace-countably-metacompact.md), [paracompactness](closed-subspace-paracompact.md) and [countable paracompactness](closed-subspace-countably-paracompact.md). So we only prove that they pass from $X$ to $G(X)$.

Let $S\subseteq X$ be the chosen dense set. For a point $z$ of an edge let $h(z)\in\mathbb R$ be its coordinate. Let $T(U,r)$ be the tube over $U$ with bound $r$. So a point $z$ of an edge from $a$ to $b$ lies in $T(U,r)$ if and only if $a,b\in U$, or $a\in U$ and $h(z)<-r$, or $b\in U$ and $h(z)>r$. Each edge is metrizable, and so it is [paracompact](metrizable-implies-paracompact.md).

Let $\mathcal C$ be an open cover of $G(X)$. For the two countable properties let it be countable. The traces of its members on $X$ cover $X$. Let $\mathcal V$ be an open refinement of this cover of $X$ that is point-finite for metacompactness and countable metacompactness, and locally finite for paracompactness and countable paracompactness. For each $V\in\mathcal V$ choose $C_V\in\mathcal C$ with $V\subseteq C_V$, and let $V'=C_V\cap T(V,1)$. This is an open set with $V'\cap X=V$.

*Point-finite refinements.* For each edge $e$ let $\mathcal P_e$ be a point-finite open cover of $e$ that refines the traces of $\mathcal C$. The sets $V'$ and the members of all $\mathcal P_e$ form an open cover of $G(X)$ that refines $\mathcal C$. A vertex $x$ lies in $V'$ only if $x\in V$, and it lies in no member of any $\mathcal P_e$. A point of an edge $e$ from $a$ to $b$ lies in $V'$ only if $a\in V$ or $b\in V$, and it lies in finitely many members of $\mathcal P_e$ and in no member of the other families. So the cover is point-finite.

*Locally finite refinements.* Now let each $\mathcal P_e$ be locally finite in $e$. Let $Q$ be the union of all sets $V'$. It is open and contains $X$. Let $D_e$ be the open set of all points $z\in e$ for which there is a point $w\in e\setminus Q$ with $|h(z)-h(w)|<1$. It contains $e\setminus Q$. So the sets $V'$ and the sets $P\cap D_e$ with $P\in\mathcal P_e$ form an open cover of $G(X)$ that refines $\mathcal C$. We show that it is locally finite.

Let $x$ be a vertex. There are an open set $U\ni x$ and $r>0$ with $T(U,r)\subseteq Q$. We may take $U$ so small that it meets only finitely many members of $\mathcal V$. Suppose that $T(U,r+1)$ meets some $V'$. If the common point is a vertex, then $U$ meets $V$. If it is a point $z$ of an edge from $a$ to $b$, then $z$ lies in $T(U,r+1)$ and in $T(V,1)$. If neither end lay in both $U$ and $V$, then one of the two sets would contain just $a$ and the other just $b$, and this gives $h(z)<-1$ and $h(z)>1$, which is impossible. So $U$ meets $V$ again, and this happens for only finitely many $V$. Suppose now that $T(U,r+1)$ contains a point $z\in D_e$. Take $w\in e\setminus Q$ with $|h(z)-h(w)|<1$. The definition of the tubes shows that $w\in T(U,r)\subseteq Q$, a contradiction. So $T(U,r+1)$ meets only finitely many sets of the cover.

Let $z$ be a point of an edge $e$ from $a$ to $b$. It has a neighbourhood in $e$ that meets only finitely many members of $\mathcal P_e$. The edge $e$ meets $V'$ only if $a\in V$ or $b\in V$, and this holds for only finitely many $V$. $\blacksquare$
