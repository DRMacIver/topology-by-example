---
name: 'Approximating finite measures along binary strings of infinite total weight'
kind: general
status: lean
lean: TopologyByExample.Forcing.SummableLaver.exists_limit
---
## Statement

Give a finite binary string $s$ weight $2^{-|s|}$, where $|s|$
is its length. Write $w(P)$ for the sum of the weights of the
strings in $P$.

A *code* $f=(L,d)$ consists of a finite list of natural numbers,
with repetitions allowed, and a natural number $d$. It is *valid
at $m$* if $d>0$, the list has at most $d$ entries and each
entry is at least $m$. For $d>0$ let $\mu_f$ put mass $1/d$ at
each entry, with multiplicities, and write
$$
 N_f(A)=\tfrac12\bigl(\mu_f(A)-\mu_f(\mathbb N\setminus A)\bigr).
$$

Let $w(P)=\infty$ and for each $s\in P$ let $g_s$ be a code valid
at $m$. Fix a positive integer $K$. There is a code $f$ valid at
$m$ such that for each $W\in\mathbb N$ there are a finite set
$C\subseteq P$ of strings of length at least $W$ and a code $E$
valid at $W$ with the following property.

For every $A\subseteq\mathbb N$ and every set $D$ of strings with
$w(D)\le 1/(16K)$, some $s\in C\setminus D$ satisfies
$$
 N_{g_s}(A)\ge N_f(A)+N_E(A)-\frac1{2K}.
$$

## Proof

We approximate a weighted average by the sum of a fixed measure
and a measure supported beyond a prescribed bound.

*The fixed part.* For each $n$ choose a finite $C_n\subseteq P$
of strings of length at least $n$ with $w(C_n)\ge1$. Only
finitely many strings are shorter than $n$. Put
$$
 \nu_n=\frac1{w(C_n)}
       \sum_{s\in C_n}2^{-|s|}\mu_{g_s}.
$$
These measures have mass at most one. Taking successive subsequences
on which the mass at each successive integer converges, and then
the diagonal, gives a subsequence converging coordinatewise to
a measure $\nu$ on $\mathbb N$. Its mass is at most one by taking
limits on finite initial segments, and it vanishes below $m$.

Put $\delta=1/(16K)$ and choose $J\ge m$ with
$\nu([J,\infty))\le\delta$. On $[m,J)$ round the masses of $\nu$
down to multiples of $1/d$ for a positive integer $d$ large
enough to lose at most $\delta$ in total. Put zero elsewhere.
Every mass $j/d$ contributes $j$ copies of its position to the
list. This gives a code $f$ valid at $m$ since the total mass
is at most one.

*The part at large indices.* Given $W$, put $V=\max(W,J)$.
Choose $n\ge W$ along the subsequence with
$$
 \sum_{j<V}|\nu_n(\{j\})-\nu(\{j\})|\le\delta.
$$
Take $C=C_n$. Since $\nu_n$ is finitely supported with rational
masses, its restriction to $[V,\infty)$ has a code $E$ valid at
$W$. The sum of the absolute differences of the masses of $\nu_n$
and $\mu_f+\mu_E$ is at most $3\delta$, allowing $\delta$ each
for approximation, rounding and the omitted part of $\nu$ on
$[J,V)$. Thus for every $A$ the weighted average of $N_{g_s}(A)$
on $C$ is at least $N_f(A)+N_E(A)-3\delta/2$.

*Deleting strings.* The proportion of weight removed by $D$ is
at most $\delta$ since $w(C)\ge1$. All the averaged numbers lie
in $[-1/2,1/2]$. The average can therefore exceed the largest
remaining number by at most $\delta$. Some remaining string gives
the claimed inequality since $3\delta/2+\delta\le1/(2K)$.
$\blacksquare$

The same $f$ for all $W$ is used to obtain
[countably many tests for a forcing on strings](alpha-hitting-tests.md).
