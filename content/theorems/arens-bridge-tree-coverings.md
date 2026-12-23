---
name: Covering properties and sequences in Arens bridge trees
kind: transfer
operator: arens-bridge-tree
clauses:
  - [~arg1.metacompact, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
  - [~result.countably-paracompact]
  - [~result.countably-compact]
  - [~arg1.anticompact, result.anticompact]
  - [~result.anticompact, arg1.anticompact]
  - [~arg1.sequentially-discrete, result.sequentially-discrete]
  - [~result.sequentially-discrete, arg1.sequentially-discrete]
  - [~result.sequential]
status: lean
lean: TopologyByExample.ArensTree.tree_coverings
lean_proof: "TopologyByExample.ArensTree.tree_coverings X"
---
## Statement

The [Arens bridge tree](../operators/arens-bridge-tree.md) over a space $X$ is [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md), [anticompact](../properties/anticompact.md) or [sequentially discrete](../properties/sequentially-discrete.md) if and only if $X$ has the same property. It is neither [countably paracompact](../properties/countably-paracompact.md) nor [countably compact](../properties/countably-compact.md) nor [sequential](../properties/sequential.md).

## Proof

Write $T$ for the tree, with the bridge $Z$ and its corners $l$ and $r$, the ultrafilter $\mathcal U$ on $I$, the apexes $a_i$ and the maps $\rho_{w,i}:Z\to T$ of the definition. No finite set belongs to $\mathcal U$. The space $X$ is a closed subspace of $T$, and the maps $\rho_{w,i}$ are closed embeddings.

*Metacompact and countably metacompact spaces.* Both properties pass to closed subspaces. For the converse we need a fact about the bridge. *Let $(P_j)_{j\in J}$ be an open cover of $Z$, and let $L$ and $R$ be finite nonempty subsets of $J$ with $l\in P_j$ for $j\in L$ and $r\in P_j$ for $j\in R$. Then there are finite nonempty sets $\kappa(z)\subseteq J$ for $z\in Z$ with $z\in P_j$ for $j\in\kappa(z)$ such that $\kappa(l)=L$, $\kappa(r)=R$ and all sets $\{z:j\in\kappa(z)\}$ are open.* Choose for every $z$ an index $e(z)$ with $z\in P_{e(z)}$. Let $\kappa(m_n)$ and $\kappa(s^c_{nk})$ consist of the chosen index. For $d=d^t_{nkj}$ let $\kappa(d)$ consist of $e(d)$ and of all $j'\in L\cup R\cup\kappa(m_n)\cup\bigcup_c\kappa(s^c_{nk})$ with $d\in P_{j'}$. The sets $\{z:j\in\kappa(z)\}$ are open because the sets $P_j$ are.

Now let $(P_j)_{j\in J}$ be an open cover of $T$ such that its trace on $X$ has a point-finite open refinement $(V_j)_{j\in J}$ with $V_j\subseteq P_j$. We define finite nonempty sets $c(x)\subseteq J$ for $x\in T$ with $x\in P_j$ for $j\in c(x)$. For $x\in X$ let $c(x)=\{j:x\in V_j\}$. For an apex let $c(a_i)$ consist of one index. If $c(w)$ is given, define $c$ on the copy $\rho_{w,i}(Z)$ by the fact about the bridge, with $R=c(a_i)$. Take $L=c(w)$ if $\rho_{w,i}(l)\in P_j$ for all $j\in c(w)$, and let $L$ consist of one index otherwise. The first case occurs for a set of $i$ in $\mathcal U$ if $w$ is a limit of the points $\rho_{w,i}(l)$ along $\mathcal U$, since $c(w)$ is finite and the sets $P_j$ are open. So the sets $\{x:j\in c(x)\}\subseteq P_j$ are open. They form a point-finite cover. If $J$ is countable, only countable covers of $X$ have been used.

*The tree is not countably paracompact.* Countable paracompactness passes to closed subspaces, so it suffices to consider $Z$. The sets $F_m=\{s^0_{0k}:k\ge m\}$ are closed, decreasing and have empty intersection. If $Z$ is countably paracompact, there are open sets $U_m\supseteq F_m$ such that no point lies in all the closures $\overline{U_m}$. Let $m$ be such that $m_0\notin\overline{U_m}$, and let $V$ be a neighbourhood of $m_0$ that is disjoint from $U_m$. For almost all $k$ we have $d^1_{0kj}\in V$ for almost all $j$. Take such a $k\ge m$. Since $s^0_{0k}\in U_m$, we have $d^1_{0kj}\in U_m$ for almost all $j$, a contradiction.

*The tree is not countably compact.* All subsets of the infinite set of apexes are closed in $T$, since a copy contains only one apex and no point $\rho_{w,i}(l)$ is an apex.

*Infinite closed discrete sets.* We show that every infinite $S\subseteq T$ with finite trace on $X$ contains an infinite set all of whose subsets are closed. We use that every infinite set $J$ contains an infinite set that does not belong to a given ultrafilter: split $J$ into two infinite parts.

First let $S$ be an infinite subset of $Z$. If infinitely many points of $S$ are not isolated, these points form the required set. If for some $n$ and $k$ there are infinitely many $j$ with a point $d^t_{nkj}$ in $S$, choose an infinite set $J\notin\mathcal V$ of such $j$, and take all these points with $j\in J$. In the remaining case $S$ has only finitely many points $d^t_{nkj}$ for given $n$ and $k$, and all its subsets are closed.

Now let $S$ be an infinite subset of $T$ with finite trace on $X$. We may assume that $S$ contains no apexes and no points of $X$, and that its trace on every copy is finite, because of what has been shown for $Z$ and for the set of apexes. A subset $F$ of $S$ is closed if no set $\{i:\rho_{w,i}(l)\in F\}$ belongs to $\mathcal U$. If these sets are finite for $F=S$, then all subsets of $S$ are closed. Otherwise there are a vertex $w$ and an infinite set $J\notin\mathcal U$ with $\rho_{w,i}(l)\in S$ for all $i\in J$. The points $\rho_{w,i}(l)$ with $i\in J$ form the required set.

*Anticompact spaces.* The property passes to closed subspaces. If $X$ is anticompact and $C\subseteq T$ is compact, then $C\cap X$ is compact and hence finite. If $C$ is infinite, it contains an infinite closed discrete set, which is impossible.

*Sequentially discrete spaces.* The property passes to subspaces. Let $X$ be sequentially discrete. Then $X$ is a $T_1$ space, and so is [the tree](arens-bridge-tree-separation.md). Let $(x_n)$ converge to $x$ in $T$, and assume that $x_n\ne x$ for infinitely many $n$. A closed set that does not contain $x$ contains $x_n$ for only finitely many $n$. So the set $S$ of all terms $x_n\ne x$ is infinite. If $S\cap X$ is infinite, then $x\in X$ and a subsequence in $X\setminus\{x\}$ converges to $x$, which is impossible. Otherwise $S$ contains an infinite closed set, a contradiction.

*The tree is not sequential.* Sequential spaces have sequential closed subspaces, so it suffices to consider $Z$. The argument for sequentially discrete spaces shows that $Z$ is sequentially discrete. So $Z\setminus\{l\}$ is sequentially closed. It is not closed, because $l$ is not isolated. $\blacksquare$
