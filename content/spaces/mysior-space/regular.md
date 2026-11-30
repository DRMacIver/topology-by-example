---
value: true
status: lean
lean: TopologyByExample.Mysior.instRegularSpace
references:
  - {source: mysior-1981, locator: "p. 652, third paragraph", note: "source of this proof, given there in outline"}
---
## Proof

We show that every neighbourhood $N$ of a point $p$ contains a closed
neighbourhood of $p$, which is the
[closed-neighbourhood form of regularity](../../properties/regular.md). Singletons
are closed, since the space is [T₁](t1.md).

*Wedges are open and closed.* $W_x$ is open: its only point on the base line is
$(x, 0)$, and it does not contain $\infty$. Its complement is open: for $z \ne x$,
the wedges $W_z$ and $W_x$ share at most one point, so all but finitely many
points of $W_z$ lie outside $W_x$; and every point of $W_x$ has first coordinate
less than $x + 2$, so a tail $T_n$ with $n \ge x + 2$ misses $W_x$.

*At a point $p = (x, y)$ with $y > 0$*, the set $\{p\}$ is open and closed.

*At a point $p = (x, 0)$*, the neighbourhood $N$ contains $W_x \setminus F$ for a
finite set $F$ of points of $W_x$ other than $p$, all off the base line. The
set $F$ is open, as a set of isolated points, so $W_x \setminus F$ is closed. It
is also open, since it contains $p$, its only point on the base line, together
with all but finitely many points of $W_x$, and does not contain $\infty$.

*At $p = \infty$*, $N$ contains some tail $T_n$. We show that the closure of the
neighbourhood $T_{n+2}$ lies in $T_n$. Let $q \notin T_n$, so $q = (x, y)$ with
$x \le n$. If $y > 0$, the open set $\{q\}$ misses $T_{n+2}$. If $y = 0$, the open
set $W_x$ contains $q$, and its points have first coordinate less than
$x + 2 \le n + 2$, so it misses $T_{n+2}$. So $q \notin \overline{T_{n+2}}$.
$\blacksquare$
