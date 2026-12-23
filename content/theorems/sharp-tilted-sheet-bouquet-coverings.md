---
name: Covering properties and complete normality of sharp tilted sheet bouquets
kind: transfer
operator: sharp-tilted-sheet-bouquet
clauses:
  - [~arg1.completely-normal, result.completely-normal]
  - [~result.completely-normal, arg1.completely-normal]
  - [~arg1.perfectly-normal, result.perfectly-normal]
  - [~result.perfectly-normal, arg1.perfectly-normal]
  - [~arg1.metacompact, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
  - [~arg1.countably-paracompact, result.countably-paracompact]
  - [~result.countably-paracompact, arg1.countably-paracompact]
status: lean
lean: TopologyByExample.SheetBouquet.sharp_coverings
lean_proof: "TopologyByExample.SheetBouquet.sharp_coverings X"
---
## Statement

The [sharp tilted sheet bouquet](../operators/sharp-tilted-sheet-bouquet.md) over a space $X$ is [completely normal](../properties/completely-normal.md), [perfectly normal](../properties/perfectly-normal.md), [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md) or [countably paracompact](../properties/countably-paracompact.md) if and only if $X$ has the same property.

## Proof

The model $Y$ of the bouquet is the [union of the rationally tilted sheets of the Knaster–Kuratowski fan](../spaces/rationally-tilted-sheets/index.md). It is [metrizable](../spaces/rationally-tilted-sheets/metrizable.md) and connected with more than one point, and the set $P$ has two points. So $P$ is a closed discrete subset of $Y$. The [proof for the sharp countable metric bridge bouquet](sharp-countable-metric-bridge-bouquet-covering.md) about the last three properties uses only that the model is metrizable and that $P$ is closed and discrete in it. So it applies here.

The other two properties pass to closed subspaces, and $X$ is a closed subspace of the bouquet. It remains to show that they pass from $X$ to the bouquet. This argument, too, uses only that $Y$ is metrizable and that $P$ is closed and discrete. Let $\pi$ be the projection of the bouquet onto $Y$, which is continuous, and let $p$ be the point of $P$ that is replaced by $X$. The set $M=\pi^{-1}(Y\setminus P)$ is open in the bouquet. It is a topological sum of copies of $Y\setminus P$, so it is metrizable. For $V\subseteq X$ and $U\subseteq Y$ with $U\cap P=\{p\}$ let $C(U,V)$ consist of $V$ and of the points over $U\setminus P$ in the copies with index in $V$. Fix a metric $d$ on $Y$ and a base $U_0\supseteq U_1\supseteq\cdots$ of open neighbourhoods of $p$ with $\overline{U_{n+1}}\subseteq U_n$ and $\overline{U_0}\cap P=\{p\}$. Also fix open sets $E_q\ni q$ in $Y$, for $q\in P$, whose closures form a discrete family.

*Completely normal spaces.* Let $X$ be completely normal, and let $H$ and $K$ be separated subsets of the bouquet. We first cover $H$ by countably many open sets whose closures do not meet $K$.

- For $n\in\mathbb N$ let $W_n$ be the union of all open $V\subseteq X$ with $C(U_n,V)\cap K=\emptyset$. Since no point of $H$ lies in $\overline K$, the sets $W_n$ cover $H\cap X$. The sets $H\cap W_n$ and $K\cap X$ are separated in $X$, so there is an open set $W'_n$ with $H\cap W_n\subseteq W'_n\subseteq W_n$ whose closure in $X$ does not meet $K$. The set $C(U_{n+1},W'_n)$ is open. A point of its closure lies in the closure of $W'_n$ in $X$, or it lies over $\overline{U_{n+1}}\setminus P$ in a copy with index in $W'_n$ and hence in $C(U_n,W_n)$. So the closure does not meet $K$. These sets cover $H\cap X$.
- For each $q\in H\cap(P\setminus\{p\})$ there is an open $B_q\ni q$ in $Y$ with $B_q\subseteq E_q$ and $\pi^{-1}(B_q)\cap K=\emptyset$. Choose an open $O_q\ni q$ with $\overline{O_q}\subseteq B_q$. The family of the sets $O_q$ is locally finite, so the closure of $\bigcup_q\pi^{-1}(O_q)$ is contained in $\bigcup_q\pi^{-1}(B_q)$ and does not meet $K$.
- The space $M$ is metrizable, so there are disjoint open sets $A\supseteq H\cap M$ and $B\supseteq K\cap M$ in $M$. For $n\ge1$ let $A_n$ be the set of all $z\in A$ with $d(\pi(z),P)>1/n$. Its closure in the bouquet is contained in $M$ and does not meet $B$. So it does not meet $K$. The sets $A_n$ cover $H\cap M$.

Let $G_0,G_1,\ldots$ be all these sets, and let $G'_0,G'_1,\ldots$ be sets obtained in the same way with $H$ and $K$ interchanged. Then
$$
\bigcup_n\Bigl(G_n\setminus\bigcup_{i\le n}\overline{G'_i}\Bigr)\quad\text{and}\quad\bigcup_n\Bigl(G'_n\setminus\bigcup_{i\le n}\overline{G_i}\Bigr)
$$
are disjoint open sets that contain $H$ and $K$.

*Perfectly normal spaces.* Let $X$ be perfectly normal. Then $X$ is [completely normal](perfectly-normal-implies-completely-normal.md), and so the bouquet is normal. It remains to show that every open set $W$ of the bouquet is a countable union of closed sets. The set $W\cap X$ is a countable union of closed subsets of the closed subspace $X$. The set $W\cap(P\setminus\{p\})$ is closed, because it is the inverse image under $\pi$ of a closed subset of $Y$. The set $W\cap M$ is a countable union of closed subsets $F$ of the metrizable space $M$, and each $F$ is the union of the sets $\{z\in F:d(\pi(z),P)\ge1/n\}$ with $n\ge1$, which are closed in the bouquet. $\blacksquare$
