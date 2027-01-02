---
name: 'The compact subspace test at countable spread under $\mathsf{MA}(\aleph_1)$'
kind: general
concerns:
  properties: [compact, r1, k1-hausdorff, countable-spread, full-transversal-dichotomy, partial-transversal-dichotomy]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.Alpha.Transversal.CoversConvergence.compact_spread
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Suppose $X$ has [countable spread](../properties/countable-spread.md)
and is [$R_1$](../properties/r1.md) or
[$k_1$-Hausdorff](../properties/k1-hausdorff.md).
If the compact subspaces
[cover convergence on countable sets](transversal-full-subspaces.md),
then $X$ satisfies both the [full](../properties/full-transversal-dichotomy.md)
and [partial](../properties/partial-transversal-dichotomy.md)
transversal dichotomies.

## Proof

Each compact subspace $K$ has countable spread. It is $R_1$ by
heredity in the first case and by Hausdorffness in the second.
Since $K$ is compact it is weakly locally compact, so by
[the countable spread theorem](ma-aleph-one-r1-countable-spread-weakly-locally-compact-hereditarily-lindelof.md)
it is first countable. Countable local bases give
$cs^*$-networks. Apply the
[network test on this family](transversal-subspace-networks.md). $\blacksquare$
