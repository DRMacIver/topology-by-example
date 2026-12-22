---
name: Weakly infinite-dimensional products with zero-dimensional spaces
kind: transfer
operator: product
clauses:
  - [~arg1.compact, ~arg1.weakly-infinite-dimensional, ~arg2.zero-dimensional, ~arg2.lindelof, result.weakly-infinite-dimensional]
exchange: true
status: lean
lean: TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_prod_zeroDimensional
lean_proof: "fun _ _ _ _ ↦ TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_prod_zeroDimensional"
---
## Statement

The [product](../operators/product.md) of a [compact](../properties/compact.md) [weakly
infinite-dimensional](../properties/weakly-infinite-dimensional.md) space $X$ and a
[zero-dimensional](../properties/zero-dimensional.md) [Lindelöf](../properties/lindelof.md) space
$Y$ is weakly infinite-dimensional.

The same holds with the two factors exchanged.

## Proof

Let $(A_n,B_n)$ be pairs of disjoint closed subsets of $X\times Y$. For $y\in Y$ write
$A_n^y=\{x:(x,y)\in A_n\}$, and define $B_n^y$ similarly. Since $X$ is weakly infinite-dimensional,
there are disjoint open sets $U_n^y\supseteq A_n^y$ and $V_n^y\supseteq B_n^y$ of $X$ such that the
sets $U_n^y\cup V_n^y$ cover $X$. By compactness there is a finite set $s_y$ of indices with
$$
X=\bigcup_{n\in s_y}(U_n^y\cup V_n^y).
$$
Let $W_n^y$ be the set of $z\in Y$ with $A_n^z\subseteq U_n^y$ and $B_n^z\subseteq V_n^y$. It
contains $y$. It is open, because the projection $X\times Y\to Y$ along the compact space $X$ is
closed, and the complement of $W_n^y$ is the projection of the closed set $(A_n\setminus(U_n^y\times
Y))\cup(B_n\setminus(V_n^y\times Y))$.

In a zero-dimensional Lindelöf space every open cover is [refined by a cover by disjoint open sets](zero-dimensional-lindelof-implies-ultraparacompact.md). The members of such a cover are clopen, and only countably many are nonempty. Apply this to the sets
$\bigcap_{n\in s_y}W_n^y$ to obtain a disjoint clopen cover $\{G_k\}$ of $Y$ and points $y_k$ with
$G_k\subseteq W_n^{y_k}$ for all $n\in s_{y_k}$.

Fix $n$. We define open sets $P_n$ and $Q_n$ of $X\times Y$ separately over each $G_k$. If $n\in
s_{y_k}$, let their parts over $G_k$ be $U_n^{y_k}\times G_k$ and $V_n^{y_k}\times G_k$. If $n\notin
s_{y_k}$, partition $G_k$ into clopen sets $G$ each contained in some $W_n^y$, and use $U_n^y\times
G$ and $V_n^y\times G$. The sets $P_n$ and $Q_n$ are open and disjoint, with $A_n\subseteq P_n$ and
$B_n\subseteq Q_n$. So $L_n=(X\times Y)\setminus(P_n\cup Q_n)$ is a partition between $A_n$ and
$B_n$.

Given $(x,y)$, let $y\in G_k$. Some $n\in s_{y_k}$ has $x\in U_n^{y_k}\cup V_n^{y_k}$, and then
$(x,y)\in P_n\cup Q_n$. Hence $\bigcap_nL_n=\varnothing$.

Exchanging the two factors changes the product only by a homeomorphism, which gives the same for the
other order. $\blacksquare$
