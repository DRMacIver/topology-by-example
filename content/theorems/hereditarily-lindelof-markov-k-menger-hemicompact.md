---
name: Hemicompactness in hereditarily Lindelöf Markov $k$-Menger spaces
kind: implication
hypotheses: [hereditarily-lindelof, markov-k-menger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.hemi_of_hereditarilyLindelof
lean_proof: "@TopologyByExample.CoverGames.StrategicBounds.hemi_of_hereditarilyLindelof X t h1 h2"
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[Markov $k$-Menger](../properties/markov-k-menger.md) space
is [hemicompact](../properties/hemicompact.md).

## Proof

Use the [cofinal sequence](markov-k-menger-relative-cofinal.md) $A_n$
given by the Markov strategy. Every open cover of $X$ has a finite
subfamily covering $A_n$ for each $n$. Since the strategy
[wins with full history available](markov-k-menger-implies-strategically-k-menger.md),
enlarge each $A_n$ to a [compact set](compact-bounds-strategic-hereditarily-lindelof.md)
$K_n$. Every compact subset of $X$ lies in some $A_n$, hence in the
corresponding $K_n$. $\blacksquare$
