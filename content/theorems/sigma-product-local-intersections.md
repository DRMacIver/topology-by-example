---
name: 'Common neighbourhoods in $\Sigma$-products up to countable exceptions'
kind: general
status: lean
lean: TopologyByExample.OrdinalFunction.SigmaEmbedding.local_intersection
concerns:
  properties: [first-countable]
---
## Statement

The *$\Sigma$-product* of spaces $Y_i$ at a tuple $b\in\prod_i Y_i$
is the subspace of tuples differing from $b$ in only countably many
coordinates. Suppose $X$ embeds in a $\Sigma$-product of
[first countable](../properties/first-countable.md) spaces. Let
$(U_a)_{a\in A}$ be neighbourhoods of $p\in X$, let $\kappa$ be a
regular uncountable cardinal and let $S\subseteq A$ have size at
least $\kappa$.

There are a set $T\subseteq S$ of size at least $\kappa$ and a
neighbourhood $V$ of $p$ such that for each $x\in V$ the set
$\{a\in T:x\notin U_a\}$ is countable.

## Proof

Identify $X$ with its image. Fix a countable neighbourhood base at
each $p_i$. For each $a$, choose a finite set $F_a$ of coordinates
and one base neighbourhood at each coordinate in $F_a$ so that the
resulting cylinder meets $X$ only in $U_a$.

By the [$\Delta$-system lemma](finite-delta-system.md), on a subset
of $S$ of size at least $\kappa$ the sets $F_a$ have a common finite
root $R$ with pairwise disjoint remainders $F_a\setminus R$.
There are only countably many choices for the neighbourhoods on $R$.
By regularity, one choice occurs on a set $T$ of size at least
$\kappa$. Use just this choice on $R$ to define $V$ in $X$.

For $x\in V$, the coordinates at which $x$ differs from $p$ form a
countable set, since each tuple differs from $b$ in countably many
coordinates. Only countably many remainders can meet this set.
For every other $a\in T$, $x$ passes all the tests for $U_a$.
$\blacksquare$
