---
name: 'Cardinality of homomorphic images'
order: 20
status: lean
lean: TopologyByExample.OrdinalTail.hom_bound
---
## Statement

Let $f:G\to H$ be a group homomorphism and $g:H\to Z$ an
injection into a $T_1$ space of weight at most $\kappa$,
where $\kappa$ is infinite. If $g\circ f$ is continuous,
then $|f[G]|\le\kappa$.

## Proof

For each basic neighbourhood of $g(f(0))$ in a base of size
at most $\kappa$, choose a countable test at zero whose pattern
class maps inside that neighbourhood. Let $K$ be the union of
these tests. It has size at most $\kappa$. The intersection
of the neighbourhoods is the singleton $\{g(f(0))\}$, so every
point vanishing on $K$ lies in the kernel of $f$ by injectivity
of $g$. Thus agreement on $K$ implies equal images under $f$.
There are at most $\kappa$ patterns on $K$ by the
[first member argument](tests.md) and closure under finite sums. $\blacksquare$
