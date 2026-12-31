---
name: 'If an open map is injective over a dense set, disjoint closed sets with successively accumulating images bound the covering dimension from below'
kind: general
concerns:
  properties: [finite-dimensional]
status: lean
lean: TopologyByExample.BoundaryGerms.chain_obstruction
---
## Statement

Let $n\geq 0$ and let $f:X\to Y$ be an open map, not necessarily
continuous. Suppose the set of $y$ with
$|f^{-1}(y)|\leq 1$ is dense in $Y$. Let $E_0,\ldots,E_{n+1}$
be pairwise disjoint closed sets in $X$ with $E_0\neq\varnothing$
and
$$
f[E_i]\subseteq\overline{f[E_{i+1}]}
\quad (0\leq i\leq n).
$$
Then the [covering dimension](../properties/finite-dimensional.md)
of $X$ is greater than $n$.

## Proof

Any choice of open sets $V_i\supseteq E_i$ has nonempty
intersection. To see this, start with a point of $f[E_0]$.
Given a point of $f[E_i]$ in all $f[V_j]$ for $j\leq i$,
these finitely many open sets have intersection meeting
$f[E_{i+1}]$. A point of this intersection in $f[E_{i+1}]$
also belongs to $f[V_{i+1}]$.

At the last step we have shown that $\bigcap_i f[V_i]$
is nonempty. It is open, so it contains a point with at most
one preimage. Since it belongs to every $f[V_i]$, that
preimage exists and belongs to every $V_i$.

Now take the open cover
$$
U_i=X\setminus\bigcup_{j\ne i}E_j.
$$
A point of $E_i$ belongs only to $U_i$. Every open shrinking
that still covers must therefore contain $E_i$ in its $i$th
member. All $n+2$ members meet by the first part, ruling out
dimension at most $n$. $\blacksquare$
