---
name: A cardinal bound for finite-dimensional sequential $T_1$ spaces
kind: implication
hypotheses: [t1, finite-dimensional, sequential, density-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.TupleCardinality.sequential
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[sequential](../properties/sequential.md) [$T_1$](../properties/t1.md)
space of [density at most the continuum](../properties/density-at-most-c.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Suppose the covering dimension is at most $n$. Every sequence has at
most $n+1$ limits. Indeed, if $x_0,\ldots,x_{n+1}$ were distinct limits,
let $U_i$ be the complement of the other $n+1$ limits. These sets give a
finite open cover by the $T_1$ property. Shrink it to an open cover
$(V_i)$ with no point in more than $n+1$ members. Each $x_i$ belongs
only to $U_i$, so $x_i\in V_i$. The sequence must eventually lie in
every $V_i$ at once, a contradiction.

Start with a dense set of cardinality at most $\mathfrak c$. At each
successor stage add every limit of every sequence in the current set,
and take unions at limit stages. Through stage $\omega_1$ all sets
have size at most $\mathfrak c$, since $\mathfrak c^{\aleph_0}=\mathfrak c$
and each sequence contributes only finitely many limits.

Any sequence in the union at $\omega_1$ already occurs in some earlier
stage, because countably many countable ordinals have countable supremum.
The union thus contains all limits of sequences in it. It is closed
by sequentiality and dense by construction, hence equals the entire
space. $\blacksquare$
