---
name: Covers of the compact sets in copies of a space with a limit point
kind: general
concerns:
  properties: [k-menger, k-rothberger, strategically-k-menger, omega-menger, omega-rothberger, strategically-menger]
status: lean
lean: TopologyByExample.CopiesWithLimit.compact_covers
---
## Statement

Let $S$ be a compact [T₁ space](../properties/t1.md), and let $j\colon Z\to S$ be a map such that the open sets of the
space $Z$ are the preimages of the open sets of $S$. Let $X=(S\times\mathbb N)\cup\{p\}$. A set $U\subseteq X$ is open
if all the sets $U_n=\{s:(s,n)\in U\}$ are open in $S$ and, in case $p\in U$, for each $z\in Z$ there are a
neighbourhood $N$ of $j(z)$ and an $m$ with $N\subseteq U_n$ for all $n\ge m$.

Suppose that for every $z\in Z$ and every countable $D\subseteq S$ with $j(z)\notin D$ some neighbourhood of $j(z)$
misses $D$. Then the following hold.

1. If $Z$ is [ω-Menger](../properties/omega-menger.md), then $X$ is [$k$-Menger](../properties/k-menger.md).
2. If $Z$ is [ω-Rothberger](../properties/omega-rothberger.md), then $X$ is [$k$-Rothberger](../properties/k-rothberger.md).
3. If $j$ is not surjective and $X$ is [strategically $k$-Menger](../properties/strategically-k-menger.md), then $Z$ is
   [strategically Menger](../properties/strategically-menger.md).
4. If $j$ is not surjective and $X$ is $k$-Rothberger, then $Z$ is ω-Rothberger.

## Proof

For $m\in\mathbb N$ and finite $F\subseteq Z$ let
$$
T(m,F)=\{p\}\cup\{(s,n):n<m\}\cup\{(j(z),n):z\in F,\ n\in\mathbb N\}.
$$
This set is compact, because $S$ is compact and the points $(j(z),n)$ converge to $p$ as $n\to\infty$. Every
compact subset of $X$ [is contained in some $T(m,F)$](copies-with-limit-compact-sets.md).

*Parts 1 and 2.* For an open $U\subseteq X$ containing $p$ let $U^*=\{z\in Z:(j(z),n)\in U\text{ for all }n\}$. This
set is open in $Z$. Indeed, let $z\in U^*$ and let $N$ and $m$ be as in the definition of the topology. Then all
points of $Z$ with image in $N\cap\bigcap_{n<m}U_n$ belong to $U^*$. If $T(m,\varnothing)\subseteq U$ and
$F\subseteq U^*$, then $T(m,F)\subseteq U$.

Divide the given sequence of $k$-covers of $X$ into infinitely many infinite subsequences. In the $m$th subsequence
$(\mathcal U_i)_i$ we choose members so that every $T(m,F)$ with $F\subseteq Z$ finite lies in a chosen set. Then the
choices together form a $k$-cover. Let $\mathcal V_i$ be the family of all $U^*$ with $U\in\mathcal U_i$ and
$T(m,\varnothing)\subseteq U$. Every finite $F\subseteq Z$ lies in a member of $\mathcal V_i$, since some member of
$\mathcal U_i$ contains $T(m,F)$. If $Z\in\mathcal V_i$ for some $i$, then a single $U\in\mathcal U_i$ contains all
$T(m,F)$, and we choose this $U$. Otherwise each $\mathcal V_i$ is an ω-cover of $Z$. The hypothesis on $Z$ gives
finitely many members, or one member, of each $\mathcal V_i$ that together form an ω-cover. The corresponding sets $U$
have the required property.

*Preparation for parts 3 and 4.* Let $e\in S\setminus j(Z)$. For each open $V\subseteq Z$ choose an open
$\widehat V\subseteq S$ with $j^{-1}(\widehat V)=V$ and $e\notin\widehat V$. This is possible since $\{e\}$ is closed.

*Part 3.* Let $\mathcal V$ be an open cover of $Z$. For finite $\mathcal G\subseteq\mathcal V$ and $m\in\mathbb N$ let
$U(\mathcal G,m)$ consist of all points of $X$ except the $(s,m)$ with $s\notin\bigcup_{V\in\mathcal G}\widehat V$.
This set is open, and it does not contain $(e,m)$. The family $\mathcal V'$ of all the sets $U(\mathcal G,m)$ is a
$k$-cover of $X$. Indeed, for a compact $C\subseteq T(m,F)$ choose a finite $\mathcal G\subseteq\mathcal V$ covering
$F$. Then $C\subseteq U(\mathcal G,m)$.

Fix a winning strategy for the second player in the $k$-Menger game on $X$. In the Menger game on $Z$ the second
player replaces each cover $\mathcal V$ by $\mathcal V'$ and uses the strategy. The answer consists of finitely many
sets $U(\mathcal G,m)$. For each of them the second player selects the members of one such $\mathcal G$. Let $z\in Z$.
The set $\{p\}\cup\{(j(z),n):n\in\mathbb N\}$ is compact, so it lies in some selected $U(\mathcal G,m)$. Then
$j(z)\in\widehat V$ for some $V\in\mathcal G$, and $z\in V$. So the selected sets cover $Z$.

*Part 4.* Let $(\mathcal V_i)$ be a sequence of ω-covers of $Z$. For $V\in\mathcal V_i$ and $m\in\mathbb N$ let
$U(V,m)$ consist of all points of $X$ except the $(s,m)$ with $s\notin\widehat V$. For fixed $i$ these sets form a
$k$-cover of $X$. Indeed, for a compact $C\subseteq T(m,F)$ choose $V\in\mathcal V_i$ containing $F$. Then
$C\subseteq U(V,m)$. As $X$ is $k$-Rothberger, there are $V_i\in\mathcal V_i$ and $m_i$ such that the sets
$U(V_i,m_i)$ form a $k$-cover. Let $F\subseteq Z$ be finite. The compact set $T(0,F)$ lies in some $U(V_i,m_i)$, so
$j(z)\in\widehat{V_i}$ for all $z\in F$, and $F\subseteq V_i$. So the sets $V_i$ form an ω-cover of $Z$.
$\blacksquare$
