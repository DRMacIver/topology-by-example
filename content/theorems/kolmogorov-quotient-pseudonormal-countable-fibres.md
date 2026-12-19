---
name: Pseudonormality passes to the Kolmogorov quotient when its fibres are countable
kind: general
concerns: {operators: [kolmogorov-quotient], properties: [pseudonormal, countable]}
status: lean
lean: TopologyByExample.KolmogorovQuotient.pseudonormal_of_countable_fibres
---
## Statement

Let $q:X\to X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
map. If $X$ is [pseudonormal](../properties/pseudonormal.md) and every
fibre of $q$ is countable, then $X_0$ is pseudonormal.

## Proof

Let $A,B$ be disjoint closed subsets of $X_0$ with $A$ countable.
Then $q^{-1}(A)$ is a countable union of countable fibres. Thus
$q^{-1}(A)$ and $q^{-1}(B)$ are disjoint closed sets to which
pseudonormality applies. Choose disjoint open neighbourhoods $U,V$
of these sets.

Every open set of $X$ contains the entire fibre of each of its points.
Consequently $q(U)$ and $q(V)$ are disjoint, and their inverse images
are $U$ and $V$ respectively. The quotient topology makes them open,
so they separate $A$ and $B$. $\blacksquare$
