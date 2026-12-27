---
name: Convergence in the global cocountable coarsening
kind: general
concerns:
  properties: [sequential, unique-sequential-limits]
  operators: [global-cocountable-coarsening]
status: lean
lean: TopologyByExample.CocountableOpens.seqEquiv
---
## Statement

If $X$ is [sequential](../properties/sequential.md) with
[unique sequential limits](../properties/unique-sequential-limits.md),
then a sequence converges to a given point of $X$ if and only if it
converges to that point in the
[global cocountable coarsening](../operators/global-cocountable-coarsening.md)
$\mathcal G(X)$.

## Proof

The identity $X\to\mathcal G(X)$ is continuous. For the other
direction every countable closed set of $X$ stays closed.
The [countable closed set test](countable-closed-test-sequential-continuity.md)
therefore makes the identity $\mathcal G(X)\to X$ sequentially
continuous. $\blacksquare$

## Consequences

The [homotopy groups](sequential-equivalence-homotopy-groups.md)
and [singular homology](sequential-equivalence-singular-homology.md)
are preserved. So are
[weak contractibility](sequential-equivalence-weakly-contractible.md)
and [vanishing Euler characteristic](sequential-equivalence-euler.md).
