---
name: 'Selecting infinitely many labels by the odd digits of a binary sequence'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.Readings.select
---
## Statement

Let $D\subseteq\mathcal P(\mathbb N)$ be
[arithmetically closed](transversal-directed-events.md).
Let $(V_{r,d})_{r\in\mathbb N,\,d\in\mathbb N^2}$ be a
[family of clopen events coded in $D$](transversal-reading-levels.md)
in the fair coin space $\Omega=2^{\mathbb N}$. Suppose that

* each event depends only on the even digits,
* for each $d$ the events $V_{r,d}$ are pairwise disjoint as $r$
  varies, and
* for each $r$ the array $(V_{r,d})_d$ is
  [small in probability](transversal-reading-schedule.md).

Let $g:\mathbb N^2\to\mathbb N$ have its graph coded in $D$.
For every $z\in\Omega$ there are an array $(E_d)_d$ of clopen
events coded in $D$ and small in probability, and an infinite
$L\subseteq\mathbb N$, such that
$$
 r\in L,\quad r\le g(d),\quad z\in V_{r,d}
 \quad\Longrightarrow\quad z\in E_d .
$$

## Proof

*The events and labels.* Write $c(s)$ for the
[code of a finite binary word](transversal-reading-codes.md)
and $y_{\mathrm o}(i)=y(2i+1)$. Set
$$
 O_s=\{y\in\Omega\mid y_{\mathrm o}\upharpoonright |s|=s\},
 \qquad
 E_d=\bigcup_{c(s)\le g(d)} (V_{c(s),d}\cap O_s).
$$
Only finitely many words enter each union since $c$ is injective.
Thus $E_d$ is determined by finitely many digits. On words
continued by zeros the membership test uses just the codes of
$V,g$ and a check on the odd digits, so $E$ is coded in $D$.

Take $L=\{c(z_{\mathrm o}\upharpoonright j)\mid j\in\mathbb N\}$.
Different lengths give different labels, and for each such word
$s$ we have $z\in O_s$. This gives the required implication.

*Long words.* Fix $k\in\mathbb N$ and let $\mu$ denote the fair
coin probability. The events $V_{c(s),d}$ and $O_s$ depend on
disjoint finite sets of digits, so
$$
 \mu(V_{c(s),d}\cap O_s)=\mu(V_{c(s),d})2^{-|s|}.
$$
For each $d$ the terms with $|s|\ge k+1$ contribute at most
$$
 2^{-(k+1)}\sum_{c(s)\le g(d)}\mu(V_{c(s),d})\le 2^{-(k+1)}
$$
by disjointness of the events indexed by distinct labels.

*Short words.* There are fewer than $2^{k+1}$ words of length
below $k+1$. For each such $s$, smallness in probability gives
$\mu(V_{c(s),(n,m)})\le 2^{-(2k+2)}$ for all sufficiently large
$n$ and then all sufficiently large $m$. Take the maximum of
the finitely many thresholds for $n$ and, for each such $n$,
the maximum of the thresholds for $m$. The total contribution of
the short words is then at most $2^{-(k+1)}$. Adding the two
bounds gives $\mu(E_{n,m})\le 2^{-k}$. $\blacksquare$
