---
name: 'A generic test row matches a function at arbitrarily late positions'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.System.ClosedRow.hits
---
## Statement

Let $M$ be a transitive model of ZFC, $\kappa=\omega_2^M$ and
$e:\kappa\times\omega\to\kappa$ a map in $M$. Let $G$ be
[generic](../glossary/forcing.md) over $M$ for the
[comparison forcing](alpha-bounds-forcing.md) $P(e)$ and let
$T$ be its [generic table of tests](alpha-bounds-tables.md).
Put $X=\omega\times[\kappa]^{<\omega}$.

Let $F$ in $M$ assign an antichain of $P(e)$ to each
$(t,a)\in X\times\omega$. Suppose $H:X\to\omega$ satisfies
$$
 H(t)=a\quad\Longleftrightarrow\quad F(t,a)\cap G\ne\varnothing
$$
for all $t,a$. If $i$ is [closed for $F$](alpha-bounds-antichains.md),
then for every $m<\omega$ there is an $n>m$ with
$$
 T(i,n)=H(n,A_n),\qquad A_n=\{e_i(j):j<n\}.
$$

## Proof

For this $m$ use the [dense set for matching a test](alpha-bounds-density.md).
It belongs to $M$ by separation. Its definition uses $e,i,m,F$
and the order, so it requires no parameter $H$.

Take $p\in G$ in this dense set and let $n>m$ witness membership.
As $H$ is total, $a=H(n,A_n)$ exists. Hence some
$v\in F((n,A_n),a)$ belongs to $G$. It has a common extension
with $p$ in $G$, ruling out the alternative that $p$ excludes
all values.

Thus $p$ extends a member of $F((n,A_n),c)$ for some $c$ and
has $T_p(i,n)=c$. Upward closure puts that member in $G$, so
$c=H(n,A_n)$. This is the required entry of $T$. $\blacksquare$
