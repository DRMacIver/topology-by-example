---
name: 'Locally Hausdorff symmetrizable Fréchet–Urysohn spaces are semimetrizable'
kind: implication
hypotheses: [symmetrizable, frechet-urysohn, locally-hausdorff]
conclusion: semimetrizable
status: lean
lean: TopologyByExample.Develop.semi_of_local
---
## Statement

Suppose $X$ is [symmetrizable](../properties/symmetrizable.md),
[Fréchet–Urysohn](../properties/frechet-urysohn.md)
and [locally Hausdorff](../properties/locally-hausdorff.md).
Then $X$ is [semimetrizable](../properties/semimetrizable.md).

## Proof

Take decreasing symmetric balls testing openness. On any open
Hausdorff neighbourhood $H$ their restrictions still test openness.
Indeed, any relatively open set is open in $X$. Conversely, when
a restricted ball about $y$ lies in a subset of $H$, a smaller
ambient ball about $y$ lies in $H$ and therefore in that subset.

The subspace $H$ is Fréchet–Urysohn by heredity and each infinite set
in it converges to at most one point. The
[symmetric ball argument](symmetric-balls-finite-limits.md) makes
the restricted balls neighbourhoods in $H$. Since $H$ is open, each
original ball is a neighbourhood of its centre in $X$. This proves
semimetrizability. $\blacksquare$
