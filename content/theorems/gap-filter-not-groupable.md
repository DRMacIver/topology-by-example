---
name: A filter with prescribed gaps has an ω-cover without a groupable subcover
kind: general
concerns:
  properties: [omega-choose-groupable]
status: lean
lean: TopologyByExample.GapFilter.Gaps.not_omegaChooseGroupable_points
---
## Statement

Let $\mathcal F$ be a proper filter on $\mathbb N$ containing all cofinite sets. Suppose that for each
$f\colon\mathbb N\to\mathbb N$ there is $A\in\mathcal F$ such that $A\cap[n,f(n)]=\varnothing$ for infinitely many $n$. Then
$\mathcal F$, as a subspace of the Cantor space $2^{\mathbb N}$, has an open $\omega$-cover without a
[groupable ω-subcover](../properties/omega-choose-groupable.md).

## Proof

Let $V_n=\{A\in\mathcal F:n\in A\}$. These sets are open. The set $\mathbb N\setminus\{n\}$ belongs to $\mathcal F$, to all
$V_m$ with $m\ne n$ and not to $V_n$. So the $V_n$ are proper and distinct. Finitely many members of $\mathcal F$ have
nonempty intersection, and if $n$ is in the intersection they all lie in $V_n$. So the $V_n$ form an $\omega$-cover.

Suppose that it has a groupable $\omega$-subcover with blocks $\mathcal B_0,\mathcal B_1,\dots$, and put
$J_i=\{n:V_n\in\mathcal B_i\}$. The sets $J_i$ are finite, nonempty and pairwise disjoint. For each $n$ only finitely many
$J_i$ meet $\{0,\dots,n-1\}$, so there is $i(n)\ge n$ with $J_{i(n)}\subseteq[n,\infty)$. Let $f(n)=\max J_{i(n)}$ and take
$A\in\mathcal F$ which is disjoint from $[n,f(n)]$ for infinitely many $n$. For these $n$ the set $A$ is disjoint from
$J_{i(n)}$, so $A$ lies in no member of $\mathcal B_{i(n)}$. As $i(n)\ge n$, this happens for arbitrarily late blocks,
contrary to the groupability. $\blacksquare$
