---
name: Totally separated
status: lean
lean: TopologyByExample.Mysior.instTotallySeparatedSpace
order: 4
---
## Statement

For any two distinct points $p, q \in X$ there are disjoint open sets $U \ni p$
and $V \ni q$ with $U \cup V = X$.

## Proof

It suffices to find a set $W$, open and closed, containing exactly one of $p$ and
$q$; then $W$ and $X \setminus W$ will do. Exchanging the roles of $p$ and $q$ if
necessary, assume that $p \ne \infty$. Singletons are closed, since the space is
[T₁](../t1.md), and a singleton of a point off the base line is also open.

- If $p = (x, y)$ with $y > 0$, take $W = \{p\}$.
- If $p = (x, 0)$ and $q \notin W_x$, take $W = W_x$, which is open and closed (see
  the proof that the space is [regular](../regular.md)).
- If $p = (x, 0)$ and $q \in W_x$, then $q$ is off the base line, since $(x, 0)$ is
  the only point of $W_x$ on it; take $W = X \setminus \{q\}$.

$\blacksquare$
