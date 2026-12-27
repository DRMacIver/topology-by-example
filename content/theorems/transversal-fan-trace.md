---
name: 'Testing closures from traces on a dense sequence'
kind: general
concerns:
  properties: [first-countable, separable]
status: lean
lean: TopologyByExample.CompactTraceTests.closure_test
---
## Statement

In a [first countable](../properties/first-countable.md) space
$Y$ let $(d_n)$ be a dense sequence and $L$ a countable
compact set. Code each open $V$ by
$c_V\in 2^{\mathbb N}$ with $c_V(n)=1$ if and only if
$d_n\in V$. There is a $G_\delta$ set $Z\subseteq 2^{\mathbb N}$
such that
$$
 c_V\in Z\quad\Longleftrightarrow\quad
 L\cap\overline V\ne\varnothing
$$
for every open $V$.

## Proof

Take a [countable outer base](transversal-fan-outer.md)
$\mathcal W$ at $L$. For each $W\in\mathcal W$ require that
the code have a $1$ at some coordinate $n$ with $d_n\in W$.
This is an open condition. For $c_V$ it is equivalent to
$W\cap V\ne\varnothing$ by density.

Let $Z$ be the intersection of these open conditions. If
$L$ meets $\overline V$, each $W$ meets $V$. Conversely,
if $L$ misses $\overline V$, its open neighbourhood
$Y\setminus\overline V$ contains some $W$ missing $V$. $\blacksquare$
