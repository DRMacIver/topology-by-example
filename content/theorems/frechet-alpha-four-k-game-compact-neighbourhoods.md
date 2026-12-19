---
name: Compact neighbourhoods from $\alpha_4$ and $k$-cover selections
kind: implication
hypotheses: [frechet-urysohn, alpha-4, strategically-k-menger, k-rothberger]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.CoverGames.weaklyLocallyCompact_of_frechet_alphaFour
lean_proof: "@TopologyByExample.CoverGames.weaklyLocallyCompact_of_frechet_alphaFour X t h1 h2 h3 h4"
---
## Statement

Suppose $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md),
has [property $\alpha_4$](../properties/alpha-4.md) and is
[strategically $k$-Menger](../properties/strategically-k-menger.md).
If $X$ is also [$k$-Rothberger](../properties/k-rothberger.md),
then it is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

By the [game argument](relative-k-game-frechet-alpha-four.md),
each point has an open neighbourhood $V$ covered by finitely many
members of any open cover of $X$.
As a [sequential](frechet-urysohn-implies-sequential.md) space,
$X$ is [compactly generated](sequential-implies-k2-space.md) and
hence [compactly coherent](k2-space-implies-k1-space.md).
The [compact bound theorem](compact-bounds-k1.md) puts $V$ inside
a compact set, which is again a neighbourhood of the point. $\blacksquare$
