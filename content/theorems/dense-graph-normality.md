---
name: Normality properties of graphs on dense sets
kind: transfer
operator: dense-graph
clauses:
  - [~arg1.completely-normal, result.completely-normal]
  - [~arg1.separable, ~arg1.t1, ~arg1.perfectly-normal, result.perfectly-normal]
status: lean
lean: TopologyByExample.EdgeGraph.completelyNormalSpace
lean_proof: "⟨(fun h ↦ by let := h; exact (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).completelyNormalSpace), (fun h1 h2 h ↦ by let := h1; let := h2; let := h; exact (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).perfectlyNormalSpace)⟩"
---
## Statement

If $X$ is [completely normal](../properties/completely-normal.md), then so is the [graph on a dense set](../operators/dense-graph.md) $G(X)$. If $X$ is a [separable](../properties/separable.md) [perfectly normal](../properties/perfectly-normal.md) $T_1$ space, then $G(X)$ is perfectly normal.

## Proof

Let $S\subseteq X$ be the chosen dense set. For a point $z$ of an edge let $h(z)\in\mathbb R$ be its coordinate. Let $T(U,r)$ be the tube over $U$ with bound $r$. So a point $z$ of an edge from $a$ to $b$ lies in $T(U,r)$ if and only if $a,b\in U$, or $a\in U$ and $h(z)<-r$, or $b\in U$ and $h(z)>r$.

*Complete normality.* Let $X$ be completely normal, and let $A,B\subseteq G(X)$ be separated sets, that is, $\overline A\cap B=A\cap\overline B=\emptyset$. The sets $A\cap X$ and $B\cap X$ are separated in $X$. So they have disjoint open neighbourhoods $U_0$ and $V_0$ in $X$. Let $U=U_0\setminus\overline B$ and $V=V_0\setminus\overline A$. These are disjoint open sets in $X$ that contain $A\cap X$ and $B\cap X$.

For each edge $e$ let $P_e$ be the set of all $z\in e$ such that every $w\in e$ with $|h(w)-h(z)|<1$ lies in $T(U,0)\setminus\overline B$. Let $Q_e$ be the set of all $z\in e$ such that every such $w$ lies in $T(V,0)\setminus\overline A$. These sets are closed in $e$, since their complements are unions of sets of the form $\{z\in e:|h(w)-h(z)|<1\}$. The set $P_e$ misses $\overline B$ and the set $Q_e$ misses $\overline A$. They are disjoint, because $T(U,0)$ and $T(V,0)$ are disjoint. The closure of $(A\cap e)\cup P_e$ in $e$ is contained in $\overline A\cup P_e$, and so it misses $(B\cap e)\cup Q_e$. The same holds with the roles exchanged. So these two sets are separated in the metrizable space $e$, and they have disjoint open neighbourhoods $P'_e$ and $Q'_e$ in $e$.

Let $U'$ be the union of $U$ and all $P'_e$, and let $V'$ be the union of $V$ and all $Q'_e$. These sets are disjoint and contain $A$ and $B$. It remains to show that $U'$ is open, since the argument for $V'$ is the same. The edges are open, so let $x\in U$. As $x\notin\overline B$, there are an open set $W\subseteq U$ with $x\in W$ and $r>0$ such that $T(W,r)$ misses $\overline B$. Let $z$ be a point of an edge $e$ in $T(W,r+1)$. Every $w\in e$ with $|h(w)-h(z)|<1$ lies in $T(W,r)\subseteq T(U,0)\setminus\overline B$. So $z\in P_e$. Hence $T(W,r+1)\subseteq U'$.

*Perfect normality.* Let $X$ be separable, $T_1$ and perfectly normal. Then [$G(X)$ is normal](dense-graph-normal.md). It remains to show that every open set $O$ of $G(X)$ is a countable union of closed sets. The set $O\cap X$ is open in $X$. So it is a countable union of closed sets of $X$, and these are closed in $G(X)$. There are only countably many edges, because $X$ is separable. For each edge $e$, the open subset $O\cap e$ of the metrizable space $e$ is a countable union of sets $F_n$ that are closed in $e$. The sets $\{z\in F_n:|h(z)|\le m\}$ with $m\in\mathbb N$ are [closed in $G(X)$](dense-graph-separation.md), and their union is $O\cap e$. $\blacksquare$
