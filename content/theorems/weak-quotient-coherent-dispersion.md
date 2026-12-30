---
name: 'Countable $cs^*$-character from coherence and a dispersion set'
kind: general
concerns:
  properties: [weakly-first-countable, t1, coherent, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.RadialMore.Weak.csStar_coherent
---
## Statement

Let $q:X\to Y$ be a countable-to-one quotient map. Suppose $X$ is
[weakly first countable](../properties/weakly-first-countable.md)
and $Y$ is [coherent](../properties/coherent.md),
[$T_1$](../properties/t1.md) and has a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
$E$. Then $Y$ has
[countable $cs^*$-character](alpha-4-countable-cs-star.md).

## Proof

For a decreasing weak base $B_n(p)$ on $X$ put $D_n(p)=q[B_n(p)]$.
A set $W\subseteq Y$ is open exactly when each $p$ over $W$ has
some $D_n(p)\subseteq W$. At $y\in Y$ use **all** $D_n(p)$ with
$q(p)\in E\cup\{y\}$. This family is countable by the fibre hypothesis.

Let $U$ be an open neighbourhood of $y$ and $S$ an infinite set converging
to $y$, so each neighbourhood of $y$ misses only finitely many points
of $S$. Discard the points outside $U$ and $y$ itself. We seek a member
of the family inside $U$ meeting $S$ infinitely often.

*Finding a second limit.* If $p$ lies over $y$ and every $D_n(p)$
meets $S$, then each meets it infinitely often. Indeed, a finite
intersection could be avoided by a later set, since it is closed and
misses $y$. In that case take a sufficiently late $D_n(p)\subseteq U$.

Otherwise $Y\setminus S$ fails the open set test at some $p$ with
$z=q(p)\ne y$. Choosing a point in each $D_n(p)\cap S$ gives a sequence
converging to $z\notin S$. Its range $T$ is infinite by $T_1$ and
converges to both $y$ and $z$.

*An infinite cofinite subspace.* For every $A\subseteq T$, the sets
$A\cup\{y\}$ and $A\cup\{z\}$ are compact by convergence. Both are
saturated by $T_1$, so coherence makes their intersection $A$ compact.
Thus $T$ is [Noetherian](../properties/noetherian.md).
Choose a minimal infinite relatively closed subset $M$ of $T$.
Every open set meeting $M$ contains all but finitely many of its
points by minimality.

*Finding a test over $E$.* Put $C=\overline M$. Any two open sets
meeting $C$ meet $M$ in cofinite sets, so their intersection meets
$C$. If $C\setminus E$ were dense in $C$, the same intersection
property would hold in $C\setminus E$, making it connected. It would
then have at most one point by total disconnectedness. This is
impossible since finite sets are closed and $C$ is infinite.
Consequently some open $V$ meets $M$ and satisfies $V\cap C\subseteq E$.

Choose $a\in V\cap M$. The set $(U\cap V)\setminus(M\setminus\{a\})$
is not open, as it meets $M$ in just one point. At a point $p$ over it
where the open set test fails, all sufficiently late $D_n(p)$ lie
inside $U\cap V$ and must meet $M\setminus\{a\}$. Thus $q(p)$ lies
in $V\cap C$ and hence in $E$. Those intersections are infinite, since
$q(p)\notin M\setminus\{a\}$ and a later test can avoid any finite
subset of $M\setminus\{a\}$. As $M\subseteq S$, this gives the required
member of the countable family. $\blacksquare$
