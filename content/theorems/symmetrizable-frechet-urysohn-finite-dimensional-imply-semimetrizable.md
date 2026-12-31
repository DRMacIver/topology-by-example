---
name: 'Semimetrizability of finite-dimensional symmetrizable Fréchet–Urysohn spaces'
kind: implication
hypotheses: [symmetrizable, frechet-urysohn, finite-dimensional]
conclusion: semimetrizable
status: lean
lean: TopologyByExample.Develop.semi_of_dimension
---
## Statement

Suppose $X$ is [symmetrizable](../properties/symmetrizable.md),
[Fréchet–Urysohn](../properties/frechet-urysohn.md) and
[finite-dimensional](../properties/finite-dimensional.md).
Then $X$ is [semimetrizable](../properties/semimetrizable.md).

## Proof

Symmetrizability gives [$T_1$](symmetrizable-implies-t1.md).
Finite covering dimension then
[bounds the number of simultaneous limits](finite-dimension-simultaneous-limits.md)
of any infinite set. Apply the
[symmetric ball test](symmetric-balls-finite-limits.md). $\blacksquare$
