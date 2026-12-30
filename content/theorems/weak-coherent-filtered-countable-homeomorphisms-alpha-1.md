---
name: '$\alpha_1$ under coherence and well-filteredness with a countable homeomorphism group'
kind: implication
hypotheses: [weakly-first-countable, r0, coherent, well-filtered, countable-homeomorphism-group]
conclusion: alpha-1
status: lean
lean: TopologyByExample.KolmogorovQuotient.alpha_of_weak
lean_proof: >-
  @TopologyByExample.KolmogorovQuotient.alpha_of_weak X t h2
  (@TopologyByExample.KolmogorovQuotient.bounded_of_filtered X t h2 h3 h4)
  (@TopologyByExample.KolmogorovQuotient.weak_countable_group X t h1 h5)
---
## Statement

Every [weakly first countable](../properties/weakly-first-countable.md)
[coherent](../properties/coherent.md)
[well-filtered](../properties/well-filtered.md)
[$R_0$](../properties/r0.md) space whose [homeomorphism group is countable](../properties/countable-homeomorphism-group.md)
has property [$\alpha_1$](../properties/alpha-1.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[$T_1$](kolmogorov-quotient-r0.md) and the group hypothesis lets
[weak first countability descend](kolmogorov-quotient-weak-finite-fibres.md).
It retains [coherence](kolmogorov-quotient-coherent.md)
and [well-filteredness](kolmogorov-quotient-well-filtered.md).
It is therefore [$k_2$-Hausdorff](t1-coherent-well-filtered-implies-k2-hausdorff.md)
and has [unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md).
The [weak base theorem](weakly-first-countable-unique-sequential-limits-implies-alpha-1.md)
gives $\alpha_1$ in the quotient, and
[$\alpha_1$ lifts](kolmogorov-quotient-alpha-1.md).
$\blacksquare$
