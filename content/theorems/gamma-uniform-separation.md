---
name: Uniform separation of binary sequences in a disjoint sum
kind: general
status: lean
lean: TopologyByExample.GammaPair.uniform_separation
concerns:
  spaces: [cantor-set]
  operators: [sum]
---
## Statement

Let $X,Y$ be subspaces of [Cantor space](../spaces/cantor-set/index.md)
$2^{\mathbb N}$. Suppose that for every $x\in X$ and $y\in Y$ the
sequences $x$ and $y$ differ infinitely often. If the
[disjoint sum](../operators/sum.md) $X\sqcup Y$ satisfies
[$S_1(\Omega,\Gamma)$](gamma-cover-diagonal-selection.md), there is
a function $f\colon\mathbb N\to\mathbb N$ such that, for every $x\in X$
and $y\in Y$, all sufficiently large $n$ satisfy
$$
x(i)\ne y(i)\quad\text{for some }n\le i<f(n).
$$

## Proof

Fix $n$ and a finite subset $F$ of the sum. For every pair consisting
of one point of $F$ from each side, choose a coordinate at least $n$
on which they differ. Let $m$ exceed all these coordinates. Replace
each point in $F$ by the open neighbourhood in its own summand of
sequences agreeing with it on $[n,m)$. The union $U(n,F)$ of these
neighbourhoods contains $F$. Every pair from opposite sides in this
union still differs on $[n,m)$.

For each $n$, the family of all $U(n,F)$ contains every finite subset
in some member. If the whole sum occurs, repeat it throughout row $n$.
Otherwise this family is an [$\omega$-cover](gamma-and-omega-covers.md).
Take a $\gamma$-subcover and use a sequence of distinct members as
row $n$. In either case each point belongs to every sufficiently late
member of the row.

Apply the [diagonal selection argument](gamma-cover-diagonal-selection.md)
to choose one such neighbourhood union per row so that each point
belongs to the choices eventually. Let $f(n)$ be the bound $m$ used
for the choice in row $n$. Each fixed pair from opposite sides belongs
together to all sufficiently late choices, as required. $\blacksquare$
