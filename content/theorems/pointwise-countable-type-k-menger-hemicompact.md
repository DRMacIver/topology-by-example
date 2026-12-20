---
name: $k$-Menger selection and hemicompactness in spaces of pointwise countable type
kind: general
concerns:
  properties: [k-menger, hemicompact, compact]
status: lean
lean: TopologyByExample.CoverGames.pointwiseCountableType_kMenger_iff
---
## Statement

Suppose each point of $X$ belongs to a compact set $K$ with a countable
outer base, a sequence of open neighbourhoods of $K$ refining every open
neighbourhood of $K$. Then $X$ is [$k$-Menger](../properties/k-menger.md)
if and only if it is [hemicompact](../properties/hemicompact.md).

## Proof

At $x\in K$, ask for a point in each member of the outer base in turn.
These are neighbourhoods of $x$, and the replies meet every open
neighbourhood of $K$. The [compact-target criterion](compact-neighbourhood-game-hemicompact.md)
gives the equivalence. $\blacksquare$
