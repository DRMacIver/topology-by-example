---
name: "Bounded part of Bell's ladder space"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.BellLadder.BoundedSpace"
  module: TopologyByExample.Spaces.BellLadderBoundedSpace
references:
  - {source: bell-1989-ideals-partial-functions, locator: "Example 1", note: "the total-ideal construction whose finite-zero patterns give the ambient compact space (attribution from the formal proof, not checked against the paper)"}
  - {source: baillif-mo-124458, locator: "question 124458", note: "asks for a normal, ccc, countably compact, first countable, non-compact space in ZFC"}
---
## Definition

Write $D = \mathbb{N} \times \mathbb{N}$ and let $\omega_1$ be the set of countable ordinals.

*The ladder.* There are functions $\ell_\alpha : \mathbb{N} \to \mathbb{N}$, $\alpha < \omega_1$, with
$\ell_\alpha(n) \ge 1$ for all $n$ and such that for $\alpha < \beta$ we have $\ell_\alpha(n) < \ell_\beta(n)$
for all sufficiently large $n$. Choose them by recursion: index the earlier levels $\alpha < \beta$ injectively by natural numbers $k(\alpha)$, and put
$\ell_\beta(n) = 1 + \max\{\ell_\alpha(n) : \alpha < \beta,\ k(\alpha) \le n\}$ (the maximum of the empty set being $0$).
Then $\ell_\alpha(n) < \ell_\beta(n)$ for $n \ge k(\alpha)$. For each
$\alpha < \omega_1$ put
$$D_\alpha = \{(n, m) \in D : m < \ell_\alpha(n)\}.$$

*The cube.* Let $I$ be the disjoint union of $D$ and the set of pairs $(\alpha, t)$ with $\alpha < \omega_1$ and
$t \subseteq D$ finite. Give $\{0, 1\}^I$ the product topology. For a point $y$ write $f_y : D \to \{0, 1\}$ for
its restriction to the coordinates in $D$.

A function $f : D \to \{0, 1\}$ has *pattern $t$ at level $\alpha$* if, for every $d \in D_\alpha$, $f(d) = 0$ exactly
when $d \in t$. For a finite set $s \subseteq D$ let $g_s \in \{0, 1\}^I$ be the point with
$g_s(d) = 0$ exactly when $d \in s$ (for $d \in D$), and whose coordinate $(\alpha, t)$ is $1$ exactly when
$f_{g_s}$ has pattern $t$ at level $\alpha$. Let
$$K = \overline{\{g_s : s \subseteq D \text{ finite}\}}$$
be the closure of these points in $\{0, 1\}^I$. It is a closed subset of a compact space, hence compact.

*Levels.* A point $y \in K$ is *positive* at $(\alpha, t)$ if its coordinate there is $1$. Level $\alpha$ is *active* for
$y$ if $y$ is positive at $(\alpha, t)$ for some $t$, and $y$ is *bounded at* $\alpha$ if no level $\beta \ge \alpha$ is active
for $y$.

The **bounded part of Bell's ladder space** is the subspace
$$X = \{y \in K : y \text{ is bounded at some } \alpha < \omega_1\}$$
of $\{0, 1\}^I$. It is the union of the increasing family of compact sets
$\{y \in K : y \text{ is bounded at } \alpha\}$, $\alpha < \omega_1$. The coordinates of $K$ at the pairs $(\alpha, t)$ follow the finite-zero
patterns used in Bell's construction of spaces of ideals of partial functions.

## Basic facts

The facts below are used on the value pages.

**Fact 1 (the domains).** Let $\alpha < \beta < \omega_1$. Then $D_\alpha \setminus D_\beta$ is finite and
$D_\beta \setminus D_\alpha$ is infinite. Each $D_\alpha$ is infinite. If $R$ is a finite set of levels below $\alpha$ and
$T \subseteq D$ is finite, there is $d \in D_\alpha \setminus T$ lying in no $D_r$, $r \in R$.

*Proof.* Choose $k$ with $\ell_\alpha(n) < \ell_\beta(n)$ for $n \ge k$. A point of $D_\alpha \setminus D_\beta$ is
$(n, m)$ with $n < k$ and $m < \max_{j < k} \ell_\alpha(j)$, so there are finitely many. The points
$(n, \ell_\alpha(n))$, $n \ge k$, lie in $D_\beta \setminus D_\alpha$. Each $D_\alpha$ contains $(n, 0)$ for every
$n$, since $\ell_\alpha \ge 1$. For the last claim, if $R$ is empty use that $D_\alpha$ is infinite; otherwise let
$r_0$ be the largest element of $R$. The set $D_\alpha \setminus D_{r_0}$ is infinite, and
$\bigcup_{r \in R} (D_r \setminus D_{r_0})$ is finite, so some $d \in D_\alpha \setminus D_{r_0}$ avoids $T$ and
this union; it lies in no $D_r$. $\blacksquare$

**Fact 2 (patterns).** Let $f : D \to \{0, 1\}$ have pattern $t$ at level $\beta$ and let $\alpha \le \beta$. Then
$f$ has pattern $s$ at level $\alpha$ for some finite $s \subseteq D$.

*Proof.* Let $s$ be the set of $d \in t \cup (D_\alpha \setminus D_\beta)$ with $f(d) = 0$. This set is finite by
Fact 1. A point $d \in D_\alpha \cap D_\beta$ has $f(d) = 0$ exactly when $d \in t$, and then $d \in s$ exactly when
$f(d) = 0$. A point of $D_\alpha \setminus D_\beta$ has $f(d) = 0$ exactly when $d \in s$. $\blacksquare$

**Fact 3 (the points of $K$).** Let $y \in K$.

1. If $y$ is positive at $(\alpha, t)$, then $f_y$ has pattern $t$ at level $\alpha$.
2. If $\alpha \le \beta$, $y$ is positive at $(\beta, t)$ and $f_y$ has pattern $s$ at level $\alpha$, then $y$ is
   positive at $(\alpha, s)$.
3. If level $\beta$ is active for $y$ and $\alpha \le \beta$, then level $\alpha$ is active for $y$. If level $\alpha$ is
   active, then $y$ is positive at $(\alpha, s)$ exactly when $f_y$ has pattern $s$ at level $\alpha$.

In particular, $y$ is determined by $f_y$ together with the set of its active levels, which is an initial segment of $\omega_1$.

*Proof.* (1) Every neighbourhood of $y$ contains some $g_u$ agreeing with $y$ at $(\alpha, t)$ and at a given
finite set of points of $D$. Then $g_u$ is positive at $(\alpha, t)$, so $f_{g_u}$ has pattern $t$ at level $\alpha$, and
agreement at a point $d \in D_\alpha$ shows that $f_y(d) = 0$ exactly when $d \in t$.

(2) By (1), $f_y$ has pattern $t$ at level $\beta$. Choose $g_u$ agreeing with $y$ at $(\alpha, s)$, at $(\beta, t)$ and
at every point of the finite set $D_\alpha \setminus D_\beta$. Then $f_{g_u}$ has pattern $t$ at level $\beta$,
and for $d \in D_\alpha \cap D_\beta$ we get $f_{g_u}(d) = 0$ exactly when $d \in t$, which is exactly when
$f_y(d) = 0$, which is exactly when $d \in s$. For $d \in D_\alpha \setminus D_\beta$, $f_{g_u}(d) = f_y(d)$, which is $0$
exactly when $d \in s$. So $f_{g_u}$ has pattern $s$ at level $\alpha$, so $g_u$ is positive at $(\alpha, s)$, and so is $y$.

(3) If $y$ is positive at $(\beta, t)$, then $f_y$ has pattern $t$ at level $\beta$ by (1), hence pattern $s$ at level
$\alpha$ for some $s$ by Fact 2, and $y$ is positive at $(\alpha, s)$ by (2). For the second sentence, "only if" is (1)
and "if" is (2) with $\beta = \alpha$. $\blacksquare$

**Fact 4 (truncation).** For $y \in K$ and $\alpha < \omega_1$ let $y{\restriction}\alpha$ be the point of $\{0, 1\}^I$ that
agrees with $y$ at every coordinate in $D$ and at every $(\beta, t)$ with $\beta < \alpha$, and has coordinate $0$ at every
$(\beta, t)$ with $\beta \ge \alpha$. Then $y{\restriction}\alpha \in X$.
Moreover $X$ is dense in $K$, and $K$ is separable.

*Proof.* Let $F$ be a finite set of coordinates; we find a point $g_{s'}$ agreeing with $y{\restriction}\alpha$ on $F$.
Let $R$ be the set of levels $\beta < \alpha$ occurring in $F$ and $T$ the set of points of $D$ occurring in $F$
or in a pattern $t$ with $(\beta, t) \in F$. Choose $g_s$ agreeing with $y$ on $F$. For each coordinate $(\beta, t) \in F$ with $\beta \ge \alpha$ choose, by
Fact 1 (every $r \in R$ is below $\alpha \le \beta$), a point $d_{\beta,t} \in D_\beta \setminus T$ lying in no $D_r$, $r \in R$. Let $s'$ be $s$ together with these points. Then $g_{s'}$ agrees with $g_s$, hence with $y$, at the points of $D$ in $F$
(the new points avoid $T$) and at the coordinates $(\beta, t) \in F$ with $\beta < \alpha$ (the new points avoid $D_\beta$, so
patterns at level $\beta$ are unchanged). At a coordinate $(\beta, t) \in F$ with $\beta \ge \alpha$ the chosen point
$d \in D_\beta \setminus t$ lies in $s'$, so $f_{g_{s'}}$ does not have pattern $t$ at level $\beta$ and the coordinate is
$0$. Hence $y{\restriction}\alpha \in K$; it is bounded at $\alpha$, so it lies in $X$.

Given $y \in K$ and a finite set $F$ of coordinates, choose a level $\alpha < \omega_1$ greater than every level occurring in $F$. Then $y{\restriction}\alpha$ lies in $X$ and agrees with $y$ on $F$, so every neighbourhood of $y$ meets $X$: $X$ is dense in $K$. Finally, the points $g_s$ are countably many, since $D$ has countably many finite subsets, and they are dense in $K$ by its definition; so $K$ is separable. $\blacksquare$

## Description

The space $X$ is [Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md), [normal](normal.md),
[first countable](first-countable.md) and [countably compact](countably-compact.md), and it has the
[countable chain condition](countable-chain-condition.md). It is [not compact](compact.md) and
[not separable](separable.md). So these properties together do not imply compactness, and this is
so in ZFC, with no further set-theoretic hypothesis.

The space $X$ is a dense subspace of the compact space $K$. The points of $K$ missing from $X$ are those for
which every level is active. Countable compactness comes from the fact that countably many points of $X$
are bounded at a common countable level, hence lie in a compact subset of $X$. First countability comes from the fact that,
at a point bounded at level $\alpha$, each coordinate at a higher level is determined, near that point, by finitely many
coordinates in $D$ and at level $\alpha$. The countable chain condition is inherited from the separable space $K$, and $X$ is not
separable because countably many points are all bounded at a common countable level while for every countable level $\gamma$ the point $g_\emptyset{\restriction}(\gamma+1)$ of $X$ is not bounded at $\gamma$.

A first countable, countably compact Hausdorff space is
[regular](../../theorems/first-countable-t2-countably-compact-implies-regular.md), so $X$ is regular.
