---
name: A continuum bound from countable closed pseudocharacter
kind: implication
hypotheses: [almost-hereditarily-lindelof, countable-closed-pseudocharacter]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.AlmostHereditarilyLindelof.mk_le_continuum
---
## Statement

An [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md)
space with [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

At each $x\in X$ choose open neighbourhoods $U_n(x)$ whose closures
intersect in $\{x\}$. For $x\ne y$ choose a colour $c(x,y)\in\mathbb N$
with $y\notin\overline{U_{c(x,y)}(x)}$.

Suppose $|X|>\mathfrak c$. Start with one point. At each successor
stage, for every countable subset $A$ of the points chosen so far and
every map $p\colon A\to\mathbb N$, add one point $y\in X\setminus A$
with $c(x,y)=p(x)$ for all $x\in A$, if one exists. Take unions at
limit stages. At most $\mathfrak c$ points have been chosen at any
stage up to and including $\omega_1$, since
$\mathfrak c^{\aleph_0}=\mathfrak c$.

Let $H$ be the union at $\omega_1$ and take $b\in X\setminus H$.
The sets $U_{c(x,b)}(x)$ for $x\in H$ cover $H$. Thus for some
countable $A\subseteq H$ the corresponding closures cover $H$.
But $A$ was already present at a countable stage, and $b$ realises
the pattern $p(x)=c(x,b)$ on $A$. The representative chosen at the
next stage belongs to $H$ and avoids every one of those closures.
$\blacksquare$
