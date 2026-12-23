---
name: K-analytic spaces have groupable ω-subcovers
kind: implication
hypotheses: [k-analytic]
conclusion: omega-choose-groupable
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.of_compactlyAnalytic
---
## Statement

Every [K-analytic](../properties/k-analytic.md) space has the
[groupable ω-subcover property](../properties/omega-choose-groupable.md).

## Proof

Let $\mathcal U$ be an ω-cover of a K-analytic space $X$. Its members are proper subsets, so $X$ is nonempty. Every finite power of $X$ is
[K-analytic](product-k-analytic.md) and so [Lindelöf](k-analytic-implies-lindelof.md). Covering $X^d$ by countably many of the sets $U^d$ with
$U\in\mathcal U$, for every $d$, gives a countable ω-subcover. Finite deletions leave it an ω-cover, so it is infinite. Enumerate it
without repetitions as $(U_i)$. Let $Z$ be the disjoint union of the powers $X^d$ for $d\ge0$, and let $T_i\subseteq Z$ be the open
set of tuples with all entries in $U_i$. Any two points of $Z$ lie together in infinitely many of the sets $T_i$. The space $Z$ is
also K-analytic, since the first coordinate of $f$ can choose the summand. Let $(K_f)$ be a family of compact sets for $Z$.

Call $A\subseteq Z$ *bounded* if there is $h:\mathbb N\to\mathbb N$ such that for each $z\in A$ and all large $n$ there is an $i$ with
$n\le i\le h(n)$ and $z\in T_i$. As in the [proof for Polish spaces](polish-implies-omega-choose-groupable.md), countable unions of
bounded sets are bounded, and for each unbounded $A$ there are arbitrarily large $a$ such that
$A\setminus\bigcup_{a\le i\le m}T_i$ is unbounded for every $m$. We claim that $Z$ is bounded.

Suppose not, and let $E=\{(f,z):z\in K_f\}$. Call a subset of $E$ bounded if its projection to $Z$ is. The set $E$ is unbounded.
Start with two copies $A,B$ of $E$ and cutoffs $a\le b$ as above. At step $n$ remove from $A$ all pairs $(f,z)$ with $z\in T_i$ for
some $i$ with $a\le i\le b$, pass to an unbounded part on which $f(n)$ is constant, and choose a new cutoff $a'>b$. Then treat $B$ in
the same way, removing the sets $T_i$ for $b\le i\le a'$, and choose a new cutoff $b'>a'$.

Let $A_0\supseteq A_1\supseteq\cdots$ be the sets obtained on the first side and pick $(f_n,z_n)\in A_n$. The sequence $(f_n)$
converges to some $f$. Every open set containing $K_f$ contains $K_{f_n}$, and so $z_n$, for all large $n$. If no point of $K_f$
were a cluster point of $(z_n)$, then $K_f$ would be covered by finitely many open sets, each containing $z_n$ for only finitely
many $n$, which is impossible. So $(z_n)$ has a cluster point $z$. For each $n$ it is in the closure of the projection of $A_n$. As
the sets $T_i$ are open, $z$ lies in none of the sets $T_i$ removed on the first side. Similarly there is a point $z'$ lying in none
of the sets removed on the second side. Every index beyond the initial cutoff was treated on one of the two sides, so $z$ and $z'$
lie together in only finitely many of the sets $T_i$. This is a contradiction.

So some function $h$ shows that $Z$ is bounded. Put $k_0=0$ and $k_{n+1}=1+\max\{k_n,h(k_n)\}$. The blocks
$\{U_i:k_n\le i<k_{n+1}\}$ are finite and disjoint. The points of a finite set $F\subseteq X$ form a tuple in $Z$, so for all large
$n$ some $U_i$ in the $n$th block contains $F$. $\blacksquare$
