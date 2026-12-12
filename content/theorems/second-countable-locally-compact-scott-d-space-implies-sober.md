---
name: Second countable locally compact dcpos in the Scott topology are sober
kind: implication
hypotheses: [second-countable, locally-compact, scott, d-space]
conclusion: sober
status: lean
lean: TopologyByExample.SecondScott.soberSpace
references:
  - {source: he-zhang-2026-scott, locator: "Lemma 4.1 and Theorem 4.13"}
---
## Statement

Every [second countable](../properties/second-countable.md)
[locally compact](../properties/locally-compact.md)
[$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md) is [sober](../properties/sober.md).

## Proof

Let $A$ be a nonempty irreducible closed subset of $X$. We construct an
increasing sequence dense in $A$. Here we use the specialisation order
$x\le y\iff x\in\overline{\{y\}}$. The supremum of the sequence will be the
generic point of $A$.

*Compact sets and their minimal points.* Fix a countable base
$(B_j)_{j\in\mathbb N}$ and enumerate the members meeting $A$ as
$U_0,U_1,\ldots$, allowing repetitions. Irreducibility gives a point
of $A$ in each $U_0\cap\cdots\cap U_i$. Choose a compact neighbourhood
$K_i$ of such a point inside this intersection. For every open set $U$
meeting $A$, all sufficiently late $K_i$ lie in $U$.

Put $L_i=K_i\cap A$ and let $M_i$ consist of the minimal points of
$L_i$. Every $x\in L_i$ lies above some point of $M_i$. Indeed,
$L_i$ is compact, so the closure of $x$ in $L_i$ contains a minimal
nonempty closed subset by the finite intersection property and Zorn's
lemma. This subset is a singleton since $X$ is T₀ and the relative
closure of each of its points must be the whole subset. Its point is
minimal in $L_i$. In particular every $M_i$ is nonempty.

*A lower bound for a subsequence.* If a sequence $(a_n)$ lies in a
compact set $K$ contained in an open set $U$, some $d\in U$ satisfies
$d\le a_n$ for arbitrarily large $n$. Otherwise the increasing sets
$$
W_k=\{x\in U:x\not\le a_n\text{ for every }n\ge k\}
$$
cover $U$. Each $W_k$ is an upper set. To see that it is Scott-open,
suppose a directed set $D$ has supremum $s\in W_k$. Choose
$d\in D\cap U$ and then $l$ with $d\in W_l$. The open set
$$
\bigcap_{k\le n<l}\bigl(X\setminus\overline{\{a_n\}}\bigr)
$$
contains $s$, so it contains some $e\in D$. A common upper bound of
$d,e$ in $D$ lies in $W_k$. Thus the $W_k$ are open. Compactness now
gives $K\subseteq W_k$ for some $k$, impossible since $a_k\notin W_k$.

*Countable ranks.* For $\alpha<\omega_1$ define $D_\alpha$ recursively
by putting $x\in D_\alpha$ if, for each $\beta<\alpha$ and arbitrarily
large $j$, there is a $y\in M_j\cap D_\beta$ with $x\le y$.
The sets decrease with $\alpha$, and $D_0=X$.

We claim that every $M_i$ meets every $D_\alpha$. Proceed by induction
on $\alpha$, the case $0$ being clear. For $\alpha>0$ take a
nondecreasing sequence $(\beta_n)$ below $\alpha$ such that every
$\beta<\alpha$ is at most some $\beta_n$, by taking successive maxima
of an enumeration. Fix $i$ and choose $j$ with
$K_j\subseteq\operatorname{int} K_i$. Since $\operatorname{int} K_j$
also meets $A$, there is an $N$ such that $K_{N+n}\subseteq K_j$
for every $n$. By induction take $a_n\in M_{N+n}\cap D_{\beta_n}$.
The preceding argument gives $d\in\operatorname{int} K_i$ below
arbitrarily late $a_n$. Thus $d\in A$ since $A$ is closed. Choose
$x\in M_i$ below $d$. For each $\beta<\alpha$, arbitrarily late $a_n$
lie above $x$ and belong to $D_\beta$, so $x\in D_\alpha$.

*Recording basic neighbourhoods.* For $x\in M_i$ record whether
$x\in B_j$. If so, also record a finite family of basic opens covering
$L_i\setminus B_j$, each missing $x$. Such a family exists because
each $z\in L_i\setminus B_j$ satisfies $z\not\le x$ by minimality,
so some basic open contains $z$ and misses $x$. The remainder is compact.
Fix one such choice for every positive answer. For each pair $i,j$
the possible records form a countable set.

*Choosing finite chains.* At stage $n$ fix indices
$0=k_0<\cdots<k_n$ and the records for positions $r<n$ and basic
opens $B_j$ with $j<n$. Require that for every $\alpha<\omega_1$
there be a chain
$$
x_0\le\cdots\le x_n,\qquad x_r\in M_{k_r},\qquad x_n\in D_\alpha
$$
with these records. Stage zero is possible by the claim.

For each $\alpha$, take such a chain ending in $D_{\alpha+1}$ and
extend it by a point in $M_l\cap D_\alpha$ with $l>k_n$. Group these
choices by $l$ and the records at all pairs $r,j\le n$. There are
only countably many groups. One occurs for unboundedly many countable
ordinals, since countably many bounded subsets of $\omega_1$ have
bounded union. Fix its index and records for stage $n+1$. All earlier
choices of indices and records are preserved, and the decreasing
property of the $D_\alpha$ gives the requirement for every $\alpha$.

*Passing to the limit.* Choose one chain at each stage. For each fixed
position $r$ its entries from stage $r$ onwards lie in $L_{k_r}$.
Choose a cluster point $z_r$ there by compactness. For each $j$ the
record at position $r$ for $B_j$ eventually stabilises. A negative
answer implies $z_r\notin B_j$, since every neighbourhood of $z_r$
meets arbitrarily late entries. A positive answer gives a fixed finite
cover of $L_{k_r}\setminus B_j$ by open sets all avoided by the late
entries. None contains $z_r$, so $z_r\in B_j$.

Consequently any basic open containing $z_r$ eventually contains the
entries at position $r$, hence also those at position $r+1$ since
the chains are increasing. It therefore contains $z_{r+1}$. This
proves $z_r\le z_{r+1}$. The sequence is dense in $A$ because
$z_r\in K_{k_r}\cap A$ and every open set meeting $A$ contains all
sufficiently late $K_{k_r}$. By the $d$-space property its supremum
$p$ belongs to its closure $A$. Since $\overline{\{p\}}$ contains
the sequence, it equals $A$. Uniqueness follows from T₀. $\blacksquare$
