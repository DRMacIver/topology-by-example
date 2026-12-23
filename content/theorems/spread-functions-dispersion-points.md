---
name: 'Tychonoff spaces with a dispersion point and a spread function'
kind: general
concerns:
  properties: [extremally-disconnected, compact, countable-chain-condition, weight-at-most-c, connected, has-dispersion-point, countable-tightness]
status: lean
lean: TopologyByExample.LayerBases.exists_dispersion_graph
---
## Statement

There is a point $s$ of the Stone–Čech remainder $\beta[0,\infty)\setminus[0,\infty)$ such that the following holds for the space $T=\beta[0,\infty)\setminus\{s\}$.

Let $K$ be a nonempty [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [extremally disconnected](../properties/extremally-disconnected.md) space without isolated points, of [weight at most $\mathfrak c$](../properties/weight-at-most-c.md), which satisfies the [countable chain condition](../properties/countable-chain-condition.md). Let $Z$ be the one-point compactification of $K\times T$, with point at infinity $\infty$, and let $\kappa$ be $\mathfrak c$ or $2^{\mathfrak c}$.

Then there are a function $\ell:Z\to\mathbb Z$ and a dense set $Y\subseteq Z$ of cardinality $\kappa$ with the following properties. The point $\infty$ belongs to $Y$, and $Y$ contains at most one point of $\{k\}\times T$ for each $k\in K$. Every infinite subset of $Y$ has, for each $n\in\mathbb Z$, an accumulation point $y\in Y$ with $\ell(y)=n$. The subspace $Y$ is
[connected](../properties/connected.md), has a [dispersion point](../properties/has-dispersion-point.md) and is not [countably tight](../properties/countable-tightness.md).

## Proof

Let $s$ be any point of the remainder.

*Infinite closed subsets of compact Hausdorff F-spaces have at least $2^{\mathfrak c}$ points.* A space is an [F-space](../properties/f-space.md) if disjoint cozero sets in it have disjoint closures. Let $F$ be an infinite closed subset of a compact Hausdorff F-space $E$. Let $f$ and $g$ be continuous real functions on $F$ whose cozero sets are disjoint. By Tietze's theorem $|f|-|g|$ extends to a continuous function $h$ on $E$. The disjoint cozero sets $\{h>0\}$ and $\{h<0\}$ of $E$ contain those of $f$ and $g$, and their closures are disjoint. So $F$ is an F-space. As it is infinite, compact and Hausdorff, it
[contains a copy of $\beta\mathbb N$](f-space-compact-t2-infinite-implies-contains-beta-nat.md) and has [at least $2^{\mathfrak c}$ points](contains-beta-nat-implies-not-cardinality-less-than-2-to-c.md).

*The space $T$.* It is an open subspace of $\beta[0,\infty)$, so it is locally compact, and it has a dense copy of $[0,\infty)$. Hence it is separable, and as a separable regular space it has [weight at most $\mathfrak c$](separable-regular-implies-weight-at-most-c.md) and so [at most $2^{\mathfrak c}$ points](weight-at-most-c-t0-implies-cardinality-at-most-2-to-c.md). A compact open subset of $T$ is clopen in $\beta[0,\infty)$ and omits $s$. The space $\beta[0,\infty)$ is connected, since it has a connected dense subspace. So every compact open subset of $T$ is empty. In particular $T$ is not compact, and neither is $K\times T$.

*Sequences in $T$.* We show that for every sequence $(t_i)$ in $T$ some compact subset of $T$ contains $t_i$ for infinitely many $i$. Suppose not. The complement in $\beta[0,\infty)$ of an open neighbourhood of $s$ is a compact subset of $T$, so $(t_i)$ converges to $s$ in $\beta[0,\infty)$.

Suppose first that $t_i\in[0,\infty)$ for infinitely many $i$. These terms tend to infinity, since each interval $[0,r]$ is compact. So there is a strictly increasing subsequence $(t_{i_j})$ which tends to infinity. A continuous function $[0,\infty)\to[0,1]$ equal to $0$ at the terms with $j$ even and to $1$ at the
terms with $j$ odd extends to a continuous function on $\beta[0,\infty)$, which contradicts the convergence.

Otherwise $t_i$ is in the [remainder](../spaces/beta-half-line-remainder/index.md) $\beta[0,\infty)\setminus[0,\infty)$ for all large $i$. If these terms take infinitely many values, then the values form together with $s$ an infinite, countable and closed subset of the remainder. This is impossible, because the remainder is a [compact Hausdorff F-space](../spaces/beta-half-line-remainder/f-space.md). If they take only finitely many values, then the limit $s$ is one of them, which contradicts $t_i\in T$.

*Infinite subsets of $K$ have $2^{\mathfrak c}$ accumulation points.* An infinite set contains a countably infinite one, so let $S\subseteq K$ be countably infinite. As $K$ is extremally disconnected, it is [an F-space](extremally-disconnected-implies-f-space.md). So the infinite closed set $\overline S$ has at least $2^{\mathfrak c}$ points. All points of $\overline S$ outside the countable set $S$ are accumulation points of $S$, so there are at least $2^{\mathfrak c}$ of these. As $K$ is Hausdorff and has weight at most $\mathfrak c$, it has [at most $2^{\mathfrak c}$ points](weight-at-most-c-t0-implies-cardinality-at-most-2-to-c.md). So the number is exactly $2^{\mathfrak c}$.

Every nonempty open subset of $K$ contains a closed neighbourhood of one of its points. This neighbourhood is infinite, since $K$ has no isolated points. So every nonempty open subset of $K$ has $2^{\mathfrak c}$ points, and in particular $|K|=2^{\mathfrak c}$.

*Accumulation points in the product.* Let $S\subseteq K\times T$ be a countably infinite set whose points have distinct first coordinates. We show that the first coordinates of the accumulation points of $S$ form a set of cardinality $2^{\mathfrak c}$. By the property of sequences in $T$, there is a compact set $C\subseteq T$ such that $S'=S\cap(K\times C)$ is infinite. Let $\pi:K\times C\to K$ be the projection. It is a closed map, since $K\times C$ is compact. The infinite set $\pi(S')$ has $2^{\mathfrak c}$ accumulation points in $K$. Let $k$ be one of them, and let $S''$ be the set of points of $S'$ with first coordinate different from $k$. Then $k$ is in the closure of $\pi(S'')$, which is contained in the closed set $\pi(\overline{S''})$. So some $q\in\overline{S''}$ has first coordinate $k$. As $q\notin S''$, it is an accumulation point of $S''$ and hence of $S$.

*The sets to be met.* Fix a base $\mathcal B$ of $K\times T$ with $|\mathcal B|\le\mathfrak c$. The space $K$ [contains a copy of $\beta\mathbb N$](f-space-compact-t2-infinite-implies-contains-beta-nat.md), so it is [not countably tight](contains-beta-nat-implies-not-countable-tightness.md). Hence there is a set $A\subseteq K$ with a point $p$ in its closure but not in the closure of any countable subset of $A$. Let $H$ be the union of the closures of the countable subsets of $A$. Then $A\subseteq H$ and $p\in\overline H\setminus H$. Moreover,
$H$ contains the closure of each of its countable subsets: if $C\subseteq H$ is countable, then each $c\in C$ is in the closure of a countable set $A_c\subseteq A$, and $\overline C$ is contained in the closure of the countable set $\bigcup_{c\in C}A_c$.

Let $\mathcal E$ be the family of all members of $\mathcal B$, all sets $B\cap(H\times T)$ with $B\in\mathcal B$, and all sets $\overline G\cap\overline{G'}$, where $G$ and $G'$ are unions of countable subfamilies of $\mathcal B$ and the closures are taken in $K\times T$. There are at most $\mathfrak c^{\aleph_0}=\mathfrak c$ countable subfamilies of $\mathcal B$, so $|\mathcal E|\le\mathfrak c$.

*Choice of a graph.* We choose points of $K\times T$ with distinct first coordinates, together with integers as their values under $\ell$, so that the following requirements are met.

- For each $E\in\mathcal E$ whose projection to $K$ has $2^{\mathfrak c}$ points, one of the chosen points lies in $E$.
- For each countably infinite $S\subseteq K\times T$ whose points have distinct first coordinates, and for each $n\in\mathbb Z$, one of the chosen points is an accumulation point of $S$ and has value $n$.

Since $|K\times T|=2^{\mathfrak c}$ and $(2^{\mathfrak c})^{\aleph_0}=2^{\mathfrak c}$, there are at most $2^{\mathfrak c}$ requirements. Well-order them in type at most $2^{\mathfrak c}$ and choose one point for each by recursion, with value $0$ for a requirement of the first kind. At each step fewer than $2^{\mathfrak c}$ first coordinates have been used, while the set from which the point is to be chosen has a projection of cardinality $2^{\mathfrak c}$. So there is a suitable point with a new first coordinate.

Add one point with each first coordinate not used, with value $0$. This gives a set $G_0\subseteq K\times T$ with exactly one point in each $\{k\}\times T$. Put $\ell=0$ on $Z\setminus G_0$, and let $Y_1=G_0\cup\{\infty\}$. It has cardinality $2^{\mathfrak c}$. An infinite subset of $Y_1$ contains a countably infinite subset of $G_0$, whose points have distinct first coordinates. So it has accumulation points in $Y_1$ with every value.

If $\kappa=2^{\mathfrak c}$, let $Y=Y_1$. If $\kappa=\mathfrak c$, start with $\infty$, the point of $G_0$ with first coordinate $p$, and one point of $G_0\cap E$ for each $E\in\mathcal E$ whose projection has $2^{\mathfrak c}$ points. Add $\mathfrak c$ further points of $G_0$. Then enlarge the set in $\omega_1$ steps. At each successor step add, for each countably infinite subset of the set obtained so far and each $n\in\mathbb Z$, an accumulation point in $Y_1$
with value $n$. Take unions at limit steps. Each stage has cardinality $\mathfrak c$, because a set of cardinality $\mathfrak c$ has $\mathfrak c^{\aleph_0}=\mathfrak c$ countable subsets. So the union $Y\subseteq Y_1$ of all stages has cardinality $\mathfrak c$. It contains the required accumulation points, because $\omega_1$ has uncountable cofinality and so each countable subset of $Y$ is contained in some stage.

In both cases $Y$ contains $\infty$, a point with first coordinate $p$, and a point of each $E\in\mathcal E$ whose projection has $2^{\mathfrak c}$ points. It contains at most one point of each $\{k\}\times T$.

*The set $Y$ is dense.* The projection of a nonempty $B\in\mathcal B$ is open in $K$, so it has $2^{\mathfrak c}$ points and $Y$ meets $B$. Thus $Y\cap(K\times T)$ is dense in $K\times T$, which is dense in $Z$ because it is not compact.

*The space $Y$ is connected.* Suppose that $Y$ is the union of two disjoint nonempty sets that are open in $Y$. They are $Y\cap U$ and $Y\cap V$ with $U,V$ open in $Z$ and $\infty\in V$. As $Y$ is dense, $U\cap V=\varnothing$. Let $O=U\cap(K\times T)$ and $O'=V\cap(K\times T)$, and take closures in $K\times T$. Since $Y\cap(K\times T)$ is dense in $K\times T$ and contained in $O\cup O'$, we have $\overline O\cup\overline{O'}=K\times T$. The complement of
$O'$ in $K\times T$ is compact, since $V$ is an open neighbourhood of $\infty$, and it contains $\overline O$, since $O'$ is open and disjoint from $O$.

The set $O$ is nonempty, since $Y\cap U$ is nonempty and does not contain $\infty$. Fix $(k_0,t_0)\in O$, and let $k$ be a point of the open set $\{k:(k,t_0)\in O\}$. Suppose that $\overline O$ and $\overline{O'}$ have no common point in $\{k\}\times T$. Then the closed sets $\{t:(k,t)\in\overline O\}$ and $\{t:(k,t)\in\overline{O'}\}$ are disjoint and cover $T$, so the first of them is open. It is also compact, since $\overline O$ is compact. It contains $t_0$, but every compact open subset of $T$ is empty, a contradiction. So the projection of $\overline O\cap\overline{O'}$ contains a nonempty open set and has $2^{\mathfrak c}$ points.

The product $K\times T$ [satisfies the countable chain condition](product-countable-chain-condition-separable.md), since $K$ does and $T$ is separable. By Zorn's lemma there is a maximal disjoint family of nonempty members of $\mathcal B$ contained in $O$. It is countable, and its union $G$ is dense in $O$ by maximality, so $\overline G=\overline O$. In the same way $\overline{O'}=\overline{G'}$ for the union $G'$ of a countable subfamily of $\mathcal B$. So $\overline O\cap\overline{O'}$ is a member of $\mathcal E$, and $Y$ contains a point $y$ of it. If $y\in U$, then the neighbourhood
$O$ of $y$ meets $O'$. If $y\in V$, then the neighbourhood $O'$ of $y$ meets $O$. Both are impossible.

*The point $\infty$ is a dispersion point.* Let $C$ be a connected subset of $Y\setminus\{\infty\}$. The projection of $C$ to $K$ is connected. As $K$ is Hausdorff and extremally disconnected, it is [totally separated](extremally-disconnected-t2-implies-totally-separated.md), so this projection has at most one point. Since $Y$ contains at most one point with a given first coordinate, $C$ has at most one point.

*The space $Y$ is not countably tight.* Let $y=(p,t)$ be the point of $Y$ with first coordinate $p$. For a member $B\ni y$ of $\mathcal B$ there is an open neighbourhood $W$ of $p$ in $K$ with $W\times\{t\}\subseteq B$. Let $N\subseteq W$ be a closed neighbourhood of $p$. The set $N\cap H$ is infinite, because $p\in\overline H\setminus H$, and it contains the closures of its countable subsets. So
it contains the $2^{\mathfrak c}$ accumulation points of a countably infinite subset. All points of $N\cap H$ are in the projection of $B\cap(H\times T)$. Hence $Y$ meets $B\cap(H\times T)$, and $y$ is in the closure of $Y\cap(H\times T)$. If $C$ is a countable subset of $Y\cap(H\times T)$, then the closure of its projection is contained in $H$ and does not contain $p$. So $y$ is not in the closure of $C$. $\blacksquare$
