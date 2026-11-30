---
value: true
status: lean
lean: instance
---
We show that for any two distinct points $p, q$ there is a set that is open and closed, contains
one of them and not the other. At most one of the two points is the corner; say $p$ is not.

*The sets $U_{i,M}$ are closed.* Let $x \notin U_{i,M}$. If $x$ is isolated, $\{x\}$ is a
neighbourhood of $x$ missing $U_{i,M}$. If $x = (j, 0)$, then $j \ne i$, and $U_{j,1}$ lies in the
$j$-th column, so it misses $U_{i,M}$. If $x$ is the corner, $V_{i+1}$ contains no point of the
$i$-th column, so it misses $U_{i,M}$.

*Singletons of isolated points are closed*, since the space is $T_1$: a point other than
$(i, k)$ has a basic neighbourhood missing $(i, k)$ (take $M > k$ or $N > \max(i, k)$).

If $p = (i, k)$ is isolated, $\{p\}$ is open and closed and does not contain $q$. If
$p = (i, 0)$, the set $U_{i,M}$ is open and closed and contains $p$; it does not contain $q$ if
$M$ is chosen larger than $k$ when $q = (i, k)$, since $U_{i,M}$ contains no other point of the
axis, nor the corner, nor any point outside the $i$-th column. $\blacksquare$
