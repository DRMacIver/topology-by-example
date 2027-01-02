---
name: 'Omitted intervals give a common eventual lower bound exceeding a prescribed test infinitely often'
kind: general
status: lean
lean: TopologyByExample.Alpha.OmitsIntervals.lower
references:
  - source: szewczak-wludecka-towers
    locator: 'Definition 2.2 and Lemma 6.3'
    note: 'The generalised tower condition at $\aleph_1$ and the implication for cofinite scales.'
---
## Statement

Let $(x_i)_{i\in I}$ be an indexed family of functions
$\mathbb N\to\mathbb N$. Say that the family *omits intervals*
if for every strictly increasing $a:\mathbb N\to\mathbb N$
there are an infinite $U\subseteq\mathbb N$ and a countable
$C\subseteq I$ such that for every $i\notin C$
$$
 x_i[\mathbb N]\cap\bigcup_{n\in U}[a(n),a(n+1))
 \quad\text{is finite}.
$$
The exceptions are counted by index, including repetitions.

An *$\aleph_1$-generalised tower* is an uncountable set
$X\subseteq\mathbb N^{\mathbb N}$ of strictly increasing
functions which omits intervals when indexed by its own
members. Each function represents the infinite subset of
$\mathbb N$ that it enumerates.

Suppose $(x_i)_{i\in I}$ omits intervals and each $x_i$ is
strictly increasing. For every strictly increasing
$z:\mathbb N\to\mathbb N$ there is a strictly increasing $t$
exceeding $z$ infinitely often such that
[$t\le^*x_i$](bounding-dominating-splitting-numbers.md)
for all but countably many $i$.

## Proof

Set
$$
 a(0)=0,\qquad a(n+1)=a(n)+z(a(n))+1.
$$
This sequence is strictly increasing. Choose $U,C$ by interval
omission. Write $P=\{a(n)\mid n\in U\}$ for the left endpoints
and put
$$
 t(m)=m+\max\bigl(\{0\}\cup\{z(k)+1\mid k\in P,\ k\le m\}\bigr).
$$
The maximum is nondecreasing. Thus $t$ increases strictly, and
it exceeds $z$ on the infinite set $P$.

Fix $i\notin C$. Only finitely many of the selected intervals
can meet $x_i[\mathbb N]$ since the intervals are disjoint.
For every sufficiently large $k=a(n)\in P$ we have $x_i(k)\ge k$
by strict increase, so omission of the interval forces
$$
 x_i(k)\ge a(n+1)=k+z(k)+1.
$$
It follows by strict increase that $x_i(m)\ge m+z(k)+1$
for every $m\ge k$.

Choose $k_0\in P$ large enough for this argument to apply to
all $k\in P$ from $k_0$ onwards. For $m\ge k_0$ the term at
$k_0$ dominates all earlier terms in the maximum since $z$
increases. Hence $x_i(m)\ge t(m)$ for every $m\ge k_0$.
$\blacksquare$

The same argument gives [countable fibres](alpha-interval-fibres.md)
and [unboundedness for uncountable index sets](alpha-interval-unbounded.md).
At $\mathfrak b=\aleph_1$ it gives the
[cofinite scale property](alpha-interval-scale-tower.md).
