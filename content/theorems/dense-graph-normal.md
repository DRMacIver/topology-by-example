---
name: The graph on a dense set in a normal space is normal
kind: transfer
operator: dense-graph
clauses:
  - [~arg1.normal, result.normal]
  - [~result.normal, arg1.normal]
status: lean
lean: TopologyByExample.DenseGraph.normalSpace
lean_proof: "⟨fun _ ↦ TopologyByExample.DenseGraph.normalSpace, fun _ ↦ (TopologyByExample.DenseGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).normalSpace⟩"
---
## Statement

The [graph on a dense set](../operators/dense-graph.md) $G(X)$ is [normal](../properties/normal.md) if and only if $X$ is normal.

## Proof

*If $G(X)$ is normal.* The set of vertices is closed in $G(X)$, and it is a copy of $X$. [Closed subspaces of normal spaces are normal](closed-subspace-normal.md).

*If $X$ is normal.* Let $A,B\subseteq G(X)$ be disjoint closed sets. Since $X$ is normal, there are disjoint open sets $U,V\subseteq X$ with $A\cap X\subseteq U$ and $B\cap X\subseteq V$.

For an open set $W\subseteq X$ and $r\ge0$ let $T(W,r)$ be the tube over $W$: it contains the vertices in $W$, each edge with both ends in $W$, the points $t<-r$ of each edge with only its initial vertex in $W$, and the points $t>r$ of each edge with only its terminal vertex in $W$.

For each edge $e$, identified with $\mathbb R$, let $P_e$ be the set of all $t$ such that the interval $(t-1,t+1)$ of $e$ is contained in $T(U,0)\setminus B$. Let $Q_e$ be the set of all $t$ such that this interval is contained in $T(V,0)\setminus A$. If $t\notin P_e$, then some $s$ with $|s-t|<1$ lies outside $T(U,0)\setminus B$, and no $t'$ with $|s-t'|<1$ is in $P_e$. So $P_e$ is closed, and so is $Q_e$.

*Claim 1: the closed sets $(A\cap e)\cup P_e$ and $(B\cap e)\cup Q_e$ of $e$ are disjoint.* The sets $A$ and $B$ are disjoint, $P_e$ misses $B$ and $Q_e$ misses $A$. The sets $P_e$ and $Q_e$ are disjoint, because $T(U,0)$ and $T(V,0)$ are disjoint: no vertex lies in both $U$ and $V$, so an edge that meets both tubes has one end in $U$ and the other in $V$, and the tubes contain different halves of it.

So there are disjoint open sets $P'_e\supseteq(A\cap e)\cup P_e$ and $Q'_e\supseteq(B\cap e)\cup Q_e$ of the line $e$. Let $U'$ be the union of $U$ and all $P'_e$, and let $V'$ be the union of $V$ and all $Q'_e$. These sets are disjoint, and $A\subseteq U'$ and $B\subseteq V'$.

*Claim 2: $U'$ and $V'$ are open.* The edges are open, so we only consider a vertex $x\in U$. It does not lie in $B$, since $B\cap X\subseteq V$. So there are an open set $W\subseteq U$ with $x\in W$ and a number $r\ge0$ with $T(W,r)\cap B=\emptyset$. We show that $T(W,r+1)\subseteq U'$. Its vertices lie in $U$. Let $t$ be a point of an edge $e$ in $T(W,r+1)$. Then the interval $(t-1,t+1)$ lies in $T(W,r)$, which is contained in $T(U,0)$ and misses $B$. So $t\in P_e\subseteq P'_e$. The argument for $V'$ is the same, with $V$, $A$ and $Q_e$ in place of $U$, $B$ and $P_e$. $\blacksquare$
