---
name: 'Avoiding clopen events along a graph of grid points'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.Readings.Coded.avoids
---
## Statement

Let $D\subseteq\mathcal P(\mathbb N)$. A *test on the grid* is
a map $t:\mathbb N\to\mathbb N^2$ whose graph is
[coded in $D$](transversal-directed-events.md) and whose first
coordinates are strictly increasing. Its range is thus the graph
of a function on an infinite set of column numbers.

Write $\Omega=2^{\mathbb N}$ with fair coin probability $\mu$.
Let $(E_d)_{d\in\mathbb N^2}$ be a
[coded family of clopen events](transversal-reading-levels.md)
in $D$ and let $z\in\Omega$ [pass the tests from $D$](transversal-reading-codes.md).
If $D$ is [arithmetically closed](transversal-directed-events.md)
and a test $t$ on the grid satisfies
$$
 \mu(E_{t(i)})\le 2^{-i}\qquad\text{for all sufficiently large }i,
$$
then $z\in E_{t(i)}$ for only finitely many $i$.

## Proof

Take a [representation by words](transversal-reading-levels.md)
$S_d$ of $E_d$ with $w(S_d)=\mu(E_d)$ and joint code in $D$.
Choose $N$ from which the estimate holds. Put
$$
 W=\bigcup_{i\ge N} S_{t(i)}.
$$
Membership is coded in $D$, since it asserts existence of numbers
$i\ge N$ and a coded point $d=t(i)$ with the given word in $S_d$.
Also
$$
 w(W)\le\sum_{i\ge N} w(S_{t(i)})\le\sum_{i\ge N}2^{-i}<\infty .
$$
There is therefore an $M$ such that $z\upharpoonright l\notin W$
whenever $l\ge M$.

If $z\in E_{t(i)}$ for $i\ge N$, some prefix $s$ of $z$ lies
in $S_{t(i)}$. Its own weight satisfies
$2^{-|s|}\le w(S_{t(i)})\le 2^{-i}$, so $|s|\ge i$. It follows
that $i<M$, proving finiteness. $\blacksquare$
