---
name: 'Semimetrizability in well-filtered hereditarily paracompact symmetrizable Fréchet–Urysohn spaces'
kind: implication
hypotheses: [symmetrizable, frechet-urysohn, hereditarily-paracompact, well-filtered]
conclusion: semimetrizable
status: lean
lean: TopologyByExample.Develop.semi_of_filtered
---
## Statement

Suppose $X$ is [symmetrizable](../properties/symmetrizable.md),
[Fréchet–Urysohn](../properties/frechet-urysohn.md),
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
and [well-filtered](../properties/well-filtered.md).
Then $X$ is [semimetrizable](../properties/semimetrizable.md).

## Proof

The space is [$T_1$](symmetrizable-implies-t1.md), so every proper
filter has [only finitely many limits](hereditarily-paracompact-finite-filter-limits.md).
In particular this holds for the filter of sets containing all but
finitely many points of any fixed infinite set. Apply the
[symmetric ball test](symmetric-balls-finite-limits.md). $\blacksquare$
