---
name: 'A union of infinitely many disjoint rows meeting each sufficiently late graph finitely'
kind: general
concerns:
  properties: [alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.Transversal.Readings.Schedule.combine
---
## Statement

Suppose $D\subseteq\mathcal P(\mathbb N)$ has
[arithmetic closure and domination](transversal-directed-events.md)
and [reads $\mathcal P(\mathbb N)$](transversal-reading-codes.md).
Fix a [family of grid tests](transversal-reading-schedule.md)
$(t_\xi)_{\xi<\mathfrak b}$ for this $D$ satisfying the three
properties there, and put $G_\xi=t_\xi[\mathbb N]$.

Let $(S_r)_{r\in\mathbb N}$ be pairwise disjoint subsets of
$\mathbb N^2$ with $S_r\cap G_\xi$ finite for every $r,\xi$.
There is an infinite $L\subseteq\mathbb N$ and an
$\eta<\mathfrak b$ such that
$$
 \left(\bigcup_{r\in L}S_r\right)\cap G_\xi
 \quad\text{is finite for every }\xi>\eta .
$$

## Proof

*Reading the rows.* Use [one reading of the disjoint sets](transversal-reading-disjoint.md).
This gives a binary sequence $z$ passing the tests from $D$ and a
coded family $U$ of clopen events depending only on even digits.
For each $d$ the events $U_{r,d}$ are disjoint as $r$ varies and
$d\in S_r$ exactly when $z\in U_{r,d}$.

*Keeping the memberships at $z$.* Choose $t=t_\alpha$ monitoring
$U$ by the first property of the family. The sequence $t$ is
injective since its columns increase strictly. As $S_r\cap G_\alpha$
is finite, we can choose $g(r)$ so that
$$
 i\ge g(r)\quad\Longrightarrow\quad t(i)\notin S_r .
$$
Use [pointwise domination by coded functions](transversal-reading-schedule.md)
to increase $g$ to a function coded in $D$. Form the restrictions
$$
 V_{r,(n,m)}=U_{r,(n,m)}\setminus
             \bigcup_{g(r)\le i<n}U_{r,t(i)} .
$$
All subtracted events miss $z$. Thus $d\in S_r$ still means
$z\in V_{r,d}$. The
[restriction theorem](transversal-reading-restrict.md) gives
a coded family depending only on even digits, small in probability
for each fixed $r$. Disjointness at each $d$ persists.

*Selecting the union.* Each point $d$ belongs to at most one
$S_r$. Set $a(d)=r$ there and put $a(d)=0$ off the union.
Pairing the coordinates and applying pointwise domination gives
a function $f$ coded in $D$ with $a(d)\le f(d)$ everywhere. The
[selection by odd digits](transversal-reading-select.md)
gives an infinite $L$ and one coded array $E$ small in probability
such that
$$
 d\in\bigcup_{r\in L}S_r\quad\Longrightarrow\quad z\in E_d .
$$

Write $\mu$ for fair coin probability. By the third property of
the family there is an $\eta$ such that for each $\xi>\eta$,
$\mu(E_{t_\xi(i)})\le 2^{-i}$ for all sufficiently large $i$.
Since $z$ passes the tests from $D$, it
[belongs to only finitely many of these events](transversal-reading-avoid.md)
for each such $\xi$. Thus only finitely many points of $G_\xi$
belong to the union. $\blacksquare$
