---
name: '$\alpha_1$ in finite dimension with a countable homeomorphism group'
kind: implication
hypotheses: [weakly-first-countable, r0, finite-dimensional, countable-homeomorphism-group]
conclusion: alpha-1
status: lean
lean: TopologyByExample.KolmogorovQuotient.alpha_of_weak
lean_proof: >-
  @TopologyByExample.KolmogorovQuotient.alpha_of_weak X t h2
  (@TopologyByExample.KolmogorovQuotient.bounded_of_dimension X t h2 h3)
  (@TopologyByExample.KolmogorovQuotient.weak_countable_group X t h1 h4)
---
## Statement

Every [weakly first countable](../properties/weakly-first-countable.md)
[finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space whose [homeomorphism group is countable](../properties/countable-homeomorphism-group.md)
has property [$\alpha_1$](../properties/alpha-1.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[$T_1$](kolmogorov-quotient-r0.md) and the group hypothesis lets
[weak first countability descend](kolmogorov-quotient-weak-finite-fibres.md).
The quotient [retains finite dimension](kolmogorov-quotient-finite-dimensional.md).
The [weak base theorem](weakly-first-countable-t1-finite-dimensional-implies-alpha-1.md)
gives $\alpha_1$ in the quotient, and
[$\alpha_1$ lifts](kolmogorov-quotient-alpha-1.md).
$\blacksquare$
