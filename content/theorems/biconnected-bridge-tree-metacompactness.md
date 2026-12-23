---
name: Metacompactness of ultrafilter bridge trees
kind: transfer
operator: biconnected-bridge-tree
clauses:
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-paracompact, arg1.countably-paracompact]
  - [~result.metacompact, arg1.metacompact]
  - [~result.fully-t4, arg1.fully-t4]
status: lean
lean: TopologyByExample.BiconnectedBridgeTree.countablyMetacompactSpace
lean_proof: "⟨fun _ ↦ TopologyByExample.BiconnectedBridgeTree.countablyMetacompactSpace, fun _ ↦ by_contra fun h ↦ TopologyByExample.BiconnectedBridgeTree.not_countablyParacompactSpace_of_not h inferInstance, fun _ ↦ by_contra fun h ↦ TopologyByExample.BiconnectedBridgeTree.not_metacompactSpace_of_not h inferInstance, fun _ ↦ by_contra fun h ↦ TopologyByExample.BiconnectedBridgeTree.not_fullyT4Space_of_not h inferInstance⟩"
---
## Statement

If $X$ is [countably metacompact](../properties/countably-metacompact.md), so is the [ultrafilter
bridge tree](../operators/biconnected-bridge-tree.md) $T(X)$. If $T(X)$ is [countably
paracompact](../properties/countably-paracompact.md), [metacompact](../properties/metacompact.md) or
[fully T₄](../properties/fully-t4.md), then so is $X$.

## Proof

Every closed subset of $X$ is closed in $T(X)$, since its inverse image in each bridge is empty or
$\{e\}$. So $X$, with its own topology, is a closed subspace of $T(X)$.
Countable paracompactness, metacompactness and full normality pass to closed subspaces, which proves
the second statement.

*A criterion.* A space $Y$ is countably metacompact exactly when for all closed sets $F_0\supseteq
F_1\supseteq\cdots$ with empty intersection there are open sets $G_n\supseteq F_n$ with empty
intersection. Suppose that $Y$ is countably metacompact, and let $\mathcal V$ be a point-finite open
refinement of the increasing cover $\{Y\setminus F_n\}$. Assign to each member of $\mathcal V$ the
least $k$ with $V\subseteq Y\setminus F_k$, and let $G_n$ be the union of the members assigned a
number greater than $n$. Then $F_n\subseteq G_n$, and a point lies in only finitely many $G_n$.
Conversely, let $\{U_n\}$ be a countable open cover and apply the condition to
$F_n=Y\setminus(U_0\cup\cdots\cup U_n)$, replacing $G_n$ by $G_0\cap\cdots\cap G_n$. The sets $U_0$
and $U_n\cap G_{n-1}$ for $n\ge1$ form a point-finite open refinement: if $n$ is the least index
with $y\in U_n$ and $n\ge 1$, then $y\in F_{n-1}\subseteq G_{n-1}$.

*Closed covers.* Suppose that $Y=\bigcup_m C_m$ with each $C_m$ closed and countably metacompact.
Then $Y$ is countably metacompact. Given closed sets $F_n$ as in the criterion, choose for each $m$
a decreasing sequence of open sets $G_{m,n}\supseteq F_n\cap C_m$ of $Y$ with $\bigcap_n G_{m,n}\cap
C_m=\varnothing$. The sets
$$
G_n=Y\setminus\bigcup_{m\le n}(C_m\setminus G_{m,n})
$$
are open and contain $F_n$. If $y\in C_m$, then $y\notin G_{m,n}$ for some $n\ge m$, and $y\notin
G_n$.

*The tree.* Call $e,r_0,r_1,\ldots$ the marked points of the bridge $H$. They form a closed discrete
subset of $H$. Every subset of the set $A$ of apices is closed, because its trace on $X$ is empty and
its inverse image in a bridge consists of marked points. So $A$ is closed and discrete. The set $H_0$ of unmarked points of $H$ is open, and $H$ is perfectly normal, so $H_0=\bigcup_m K_m$ with each $K_m$ closed in
$H$. Let $C_m$ be the set of points of $T(X)$ that arise from a point of $K_m$ in a bridge attached
at some $w$. Suppose that $F_w\subseteq K_m$ is closed for each $w$. The union of the copies of the
sets $F_w$ in the bridges at $w$ is closed, since its trace on $X$ is empty and its inverse image in
the bridge at $w$ is $F_w$, with or without $e$. Hence $C_m$ is closed and homeomorphic to a
topological sum of copies of $K_m$. The space $K_m$ is a closed subspace of the regular Lindelöf
space $H$, so it is paracompact, and $C_m$ is countably metacompact. As $T(X)$ is the union of the
closed sets $X$, $A$ and $C_m$, it is countably metacompact. $\blacksquare$
