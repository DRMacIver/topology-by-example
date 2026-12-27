---
name: 'Cardinal bounds for disjoint tails'
kind: general
concerns:
  properties: [metrizable, meta-lindelof]
status: lean
lean: TopologyByExample.LadderSystems.Ladders.SeparatesInitial.smallCuts
references:
  - source: fuchino-et-al-2010-reflection
    locator: 'Extended version, Proposition 6.3 and Claim 6.3.1, p. 27'
    note: 'The disjoint tails on initial parts are the hypothesis used for the metrizability argument there.'
---
## Statement

Suppose every bounded initial family of [ordinal ladders](ladder-system-ordinals.md)
on $S\subseteq\Gamma$ admits disjoint tails. If $\lambda$ is an
infinite cardinal less than the cofinality of $\Gamma$, the same
holds for each family of at most $\lambda$ ladders.
Consequently all subspaces of size at most $\lambda$ are metrizable
and have point-countable bases.

## Proof

The labels of a family of at most $\lambda$ tips are bounded,
so restrict a cutoff for an initial family to the given tips.
The same argument works when the [sequences stop short of their tips](ladder-system-initial-disjointness.md).
Apply the criteria for [metrizability](../families/ladder-systems/results/small-metric.md)
and [point-countable bases](../families/ladder-systems/results/small-bases.md)
on small subspaces. $\blacksquare$
