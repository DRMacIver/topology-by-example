---
name: Compact neighbourhoods from the $k$-Menger game in Fréchet–Urysohn $\alpha_4$-spaces
kind: implication
hypotheses: [frechet-urysohn, alpha-4, strategically-k-menger]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.weaklyLocallyCompact_of_frechet_alphaFour
lean_proof: "@TopologyByExample.CoverGames.StrategicBounds.weaklyLocallyCompact_of_frechet_alphaFour X t h1 h2 h3"
---
## Statement

Let $X$ be [Fréchet–Urysohn](../properties/frechet-urysohn.md),
have [property $\alpha_4$](../properties/alpha-4.md) and be
[strategically $k$-Menger](../properties/strategically-k-menger.md).
Then $X$ is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Each point $x$ has a [neighbourhood](relative-k-game-frechet-alpha-four.md)
$V$ such that every open cover of $X$ has a finite subfamily covering
$V$. The space is [sequential](frechet-urysohn-implies-sequential.md),
hence a [$k_2$-space](sequential-implies-k2-space.md) and therefore
a [$k_1$-space](k2-space-implies-k1-space.md). Thus $V$ is contained
in a [compact set](compact-bounds-strategic-k1.md), which is a
compact neighbourhood of $x$. $\blacksquare$
