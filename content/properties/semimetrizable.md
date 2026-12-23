---
name: Semimetrizable
role: secondary
cross_ids:
  pi-base: P000102
lean: TopologyByExample.Develop.Semi X
lean_invariant: TopologyByExample.Develop.semi_iff
forms:
  adjective: semimetrizable
  predicate: is semimetrizable
  negation: is not semimetrizable
  plural: are semimetrizable
  plural_negation: are not semimetrizable
---
## Definition

A *symmetric distance* on $X$ is a function $d:X\times X\to[0,\infty)$
with $d(x,y)=d(y,x)$ and $d(x,y)=0$ exactly when $x=y$. Write
$B_d(x,r)=\{y:d(x,y)<r\}$.

A space is **semimetrizable** if it admits a symmetric distance for which
the balls of positive radius about each point form a neighbourhood base
there. The balls need not be open.

Equivalently, the space is $T_1$ and each $x$ has a neighbourhood base
$B_n(x)$ indexed by the natural numbers with $y\in B_n(x)$ if and only if
$x\in B_n(y)$. Indeed, one can use the radii $1/(n+1)$ of a symmetric
distance. Conversely, replace each $B_n(x)$ by $\bigcap_{i\le n}B_i(x)$.
For distinct $x,y$ set $d(x,y)=1/(k+1)$ where $k$ is the first index
with $y\notin B_k(x)$, and put $d(x,x)=0$. Such a $k$ exists by $T_1$,
and the balls of radius $1/(n+1)$ are the new $B_n(x)$.

## Motivation

A semimetric satisfies all the axioms of a [metric](metrizable.md) except the triangle inequality, and its balls are required to be neighbourhoods of their centres. Every [T₁ developable](../theorems/developable-t1-implies-semimetrizable.md) space is semimetrizable, and every semimetrizable space is [first countable](../theorems/semimetrizable-implies-first-countable.md) and [subparacompact](../theorems/semimetrizable-implies-subparacompact.md). Losing the triangle inequality loses normality: the [Niemytzki plane](../spaces/niemytzki-plane/index.md) is semimetrizable but not normal. The weaker [symmetrizable](../theorems/semimetrizable-implies-symmetrizable.md) property does not ask balls to be neighbourhoods.
