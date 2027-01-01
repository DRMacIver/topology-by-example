---
name: 'Interval omission gives choices eventually different from every indexed function'
kind: general
status: lean
lean: TopologyByExample.Alpha.OmitsIntervals.differentSelections
---
## Statement

Let $(x_i)_{i\in I}$ be any family of functions
$\mathbb N\to\mathbb N$ that [omits intervals](alpha-interval-lower.md).
For every sequence $(M_n)$ of infinite subsets of $\mathbb N$
there is a function $m:\mathbb N\to\mathbb N$ with $m(n)\in M_n$
for every $n$ such that for each $i\in I$,
$$
 m(n)\ne x_i(n)\qquad\text{for all sufficiently large }n.
$$

## Proof

*Leaving enough choices.* Set $a(0)=0$. Given $a(j)$, choose
$a(j+1)>a(j)$ so that
$$
 |M_n\cap[a(j),a(j+1))|\ge j+1\qquad(n\le j).
$$
There are only finitely many $M_n$ to consider at this step,
each with infinitely many elements above $a(j)$.

Take an infinite $U\subseteq\mathbb N$ and a countable $C\subseteq I$
by interval omission for $a$. Write
$V=\bigcup_{j\in U}[a(j),a(j+1))$. Thus $x_i[\mathbb N]\cap V$
is finite for $i\notin C$.

*Avoiding the exceptions.* Fix an injection $q:C\to\mathbb N$,
which also works when $C$ is empty. For each $n$ choose
$j\in U$ with $j>n$. In $M_n\cap[a(j),a(j+1))$ choose $m(n)$
outside the set
$$
 \{x_i(n)\mid i\in C,\ q(i)<n\}.
$$
This excludes at most $n$ values from at least $j+1$ choices.
For $i\in C$ the choice differs from $x_i(n)$ whenever $n>q(i)$.

For each $i\notin C$, equality would place $m(n)$ in the fixed
finite set $x_i[\mathbb N]\cap V$. Since $m(n)\ge a(j)\ge j>n$,
this happens only finitely often. $\blacksquare$

For increasing functions these choices can be
[lifted to transversals of rows of finite binary words](alpha-interval-rows.md).
