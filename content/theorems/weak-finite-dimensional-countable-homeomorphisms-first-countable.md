---
name: 'First countability in finite dimension with a countable homeomorphism group'
kind: implication
hypotheses: [weakly-first-countable, r0, finite-dimensional, countable-homeomorphism-group, frechet-urysohn]
conclusion: first-countable
status: lean
lean: TopologyByExample.KolmogorovQuotient.first_of_weak
lean_proof: >-
  @TopologyByExample.KolmogorovQuotient.first_of_weak X t h2 h5
  (@TopologyByExample.KolmogorovQuotient.bounded_of_dimension X t h2 h3)
  (@TopologyByExample.KolmogorovQuotient.weak_countable_group X t h1 h4)
---
## Statement

Every [weakly first countable](../properties/weakly-first-countable.md)
[finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) [Fréchet–Urysohn](../properties/frechet-urysohn.md)
space whose [homeomorphism group is countable](../properties/countable-homeomorphism-group.md)
is [first countable](../properties/first-countable.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[$T_1$](kolmogorov-quotient-r0.md) and the group hypothesis lets
[weak first countability descend](kolmogorov-quotient-weak-finite-fibres.md).
The quotient [retains finite dimension](kolmogorov-quotient-finite-dimensional.md).
It is also [Fréchet–Urysohn](kolmogorov-quotient-frechet-urysohn.md).
The [weak base theorem](weakly-first-countable-t1-finite-dimensional-frechet-urysohn-implies-first-countable.md)
gives first countability in the quotient, and
[first countability lifts](kolmogorov-quotient-first-countable.md).
$\blacksquare$
