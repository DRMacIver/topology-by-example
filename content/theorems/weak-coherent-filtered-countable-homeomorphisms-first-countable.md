---
name: 'First countability under coherence and well-filteredness with a countable homeomorphism group'
kind: implication
hypotheses: [weakly-first-countable, r0, coherent, well-filtered, countable-homeomorphism-group, frechet-urysohn]
conclusion: first-countable
status: lean
lean: TopologyByExample.KolmogorovQuotient.first_of_weak
lean_proof: >-
  @TopologyByExample.KolmogorovQuotient.first_of_weak X t h2 h6
  (@TopologyByExample.KolmogorovQuotient.bounded_of_filtered X t h2 h3 h4)
  (@TopologyByExample.KolmogorovQuotient.weak_countable_group X t h1 h5)
---
## Statement

Every [weakly first countable](../properties/weakly-first-countable.md)
[coherent](../properties/coherent.md)
[well-filtered](../properties/well-filtered.md)
[$R_0$](../properties/r0.md) [Fréchet–Urysohn](../properties/frechet-urysohn.md)
space whose [homeomorphism group is countable](../properties/countable-homeomorphism-group.md)
is [first countable](../properties/first-countable.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[$T_1$](kolmogorov-quotient-r0.md) and the group hypothesis lets
[weak first countability descend](kolmogorov-quotient-weak-finite-fibres.md).
It retains [coherence](kolmogorov-quotient-coherent.md)
and [well-filteredness](kolmogorov-quotient-well-filtered.md).
It is therefore [$k_2$-Hausdorff](t1-coherent-well-filtered-implies-k2-hausdorff.md)
and has [unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md).
It is also [Fréchet–Urysohn](kolmogorov-quotient-frechet-urysohn.md).
The [weak base theorem](t1-weakly-first-countable-frechet-urysohn-unique-sequential-limits-implies-first-countable.md)
gives first countability in the quotient, and
[first countability lifts](kolmogorov-quotient-first-countable.md).
$\blacksquare$
