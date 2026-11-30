---
value: true
status: lean
lean: TopologyByExample.Mysior.instTotallySeparatedSpace
---
Let $p \ne q$ be points of $X$. We find disjoint open sets $U \ni p$ and
$V \ni q$ with $U \cup V = X$.

It suffices to find a set $W$, open and closed, containing exactly one of $p$ and
$q$; then $W$ and $X \setminus W$ will do. Exchanging the roles of $p$ and $q$ if
necessary, assume that $p \ne \infty$. Singletons are closed, since the space is
[T₁](t1.md), and a singleton of a point off the base line is also open.

- If $p = (x, y)$ with $y > 0$, take $W = \{p\}$.
- If $p = (x, 0)$ and $q \notin W_x$, take $W = W_x$, which is open and closed (see
  the proof that the space is [regular](regular.md)).
- If $p = (x, 0)$ and $q \in W_x$, then $q$ is off the base line, since $(x, 0)$ is
  the only point of $W_x$ on it; take $W = X \setminus \{q\}$.

$\blacksquare$

So the space is [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md).
It is not zero-dimensional, since
[zero-dimensional spaces are completely regular](../../theorems/zero-dimensional-implies-completely-regular.md)
and the space is [not completely regular](completely-regular.md).
