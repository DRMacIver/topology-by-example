---
name: Metrizable spaces are paracompact
kind: implication
hypotheses: [metrizable]
conclusion: paracompact
status: lean
lean: TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace
cross_ids:
  pi-base: [T000012, T000056, T000264]
references:
  - {source: willard, locator: "20.9", note: "attributed there to A. H. Stone"}
---
## Statement

Every [metrizable](../properties/metrizable.md) space is
[paracompact](../properties/paracompact.md).

## Proof

Let $d$ be a metric inducing the topology of $X$, and let $\mathcal{U}$ be an
open cover of $X$. By the well-ordering theorem, fix a well-order $\prec$ of
$\mathcal{U}$. For $x \in X$ let $U(x)$ be the $\prec$-least member of
$\mathcal{U}$ containing $x$.

*Construction.* By recursion on $n = 1, 2, 3, \dots$ define, for each
$U \in \mathcal{U}$, the set $V_{U,n}$ as the union of the balls $B(p, 2^{-n})$
over the points $p$ (the *centres* of $V_{U,n}$) such that

1. $U(p) = U$,
2. $p \notin V_{W,j}$ for every $W \in \mathcal{U}$ and every $j$ with
   $1 \le j < n$, and
3. $B(p, 3 \cdot 2^{-n}) \subseteq U$.

Each $V_{U,n}$ is open, as a union of balls, and $V_{U,n} \subseteq U$ by the
third condition. So the family $\mathcal{V}$ of all $V_{U,n}$ is a family of
open sets refining $\mathcal{U}$. We show that it covers $X$ and is locally
finite.

*Claim 1: $\mathcal{V}$ covers $X$.* Let $x \in X$, put $U = U(x)$, and choose
$n \ge 1$ with $B(x, 3 \cdot 2^{-n}) \subseteq U$, which is possible since $U$ is
open. If $x \in V_{W,j}$ for some $W$ and some $j < n$, we are done. Otherwise
$x$ satisfies the three conditions for $U$ and $n$, so it is a centre of
$V_{U,n}$ and $x \in B(x, 2^{-n}) \subseteq V_{U,n}$.

*Claim 2: for fixed $n$, if $U \ne W$, $x \in V_{U,n}$ and $y \in V_{W,n}$, then
$d(x, y) > 2^{-n}$.* Let $x \in B(p, 2^{-n})$ and $y \in B(q, 2^{-n})$ with $p$
a centre of $V_{U,n}$ and $q$ a centre of $V_{W,n}$. Exchanging the roles of $U$
and $W$ (and of $x$ and $y$), we may assume that $U \prec W$. Since $W = U(q)$ is
the least member of $\mathcal{U}$ containing $q$ and $U \prec W$, we have
$q \notin U$. Since $B(p, 3 \cdot 2^{-n}) \subseteq U$, it follows that
$d(p, q) \ge 3 \cdot 2^{-n}$. By the triangle inequality
$$d(x, y) \ge d(p, q) - d(p, x) - d(q, y) > 3 \cdot 2^{-n} - 2^{-n} - 2^{-n} = 2^{-n}.$$
Consequently a set of diameter at most $2^{-n}$ (for instance a ball of radius
$2^{-n-1}$) meets at most one of the sets $V_{U,n}$, $U \in \mathcal{U}$.

*Claim 3: $\mathcal{V}$ is locally finite.* Let $x \in X$. By Claim 1, $x$ lies in
some member of $\mathcal{V}$; choose $U$ and $n$ with $x \in V_{U,n}$, and, since
$V_{U,n}$ is open, choose $j \ge 1$ with $B(x, 2^{-j}) \subseteq V_{U,n}$. We show
that the ball $B = B(x, 2^{-n-j})$ meets at most $n + j - 1$ members of
$\mathcal{V}$.

- *Indices $i \ge n + j$.* Let $W \in \mathcal{U}$ and let $q$ be a centre of
  $V_{W,i}$. Since $i > n$, the second condition for $q$ gives
  $q \notin V_{U,n}$, so $q \notin B(x, 2^{-j})$, that is, $d(x, q) \ge 2^{-j}$.
  If a point $z$ lay in $B \cap B(q, 2^{-i})$, then, since $i \ge j + 1$ and
  $n + j \ge j + 1$,
  $$d(x, q) \le d(x, z) + d(z, q) < 2^{-n-j} + 2^{-i} \le 2^{-j-1} + 2^{-j-1} = 2^{-j},$$
  a contradiction. So $B$ meets no ball around a centre of $V_{W,i}$, hence
  does not meet $V_{W,i}$.
- *Indices $1 \le i \le n + j - 1$.* Two points of $B$ are at distance less than
  $2 \cdot 2^{-n-j} \le 2^{-i}$, so by Claim 2 the ball $B$ meets at most one
  of the sets $V_{W,i}$, $W \in \mathcal{U}$, for each such $i$.

So $B$ is a neighbourhood of $x$ meeting at most $n + j - 1$ members of
$\mathcal{V}$.

By the three claims, $\mathcal{V}$ is a locally finite open refinement of
$\mathcal{U}$ covering $X$. $\blacksquare$

The proof uses only the symmetry of $d$ and the triangle inequality, so it
applies unchanged when $d$ is a *pseudometric*, a function satisfying the axioms
of a metric except that distinct points may be at distance $0$. So every space
whose topology is induced by a pseudometric is paracompact.
