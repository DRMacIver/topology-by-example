---
name: Strong paracompactness and finitely generated homology imply Lindelöfness
kind: implication
hypotheses: [strongly-paracompact, finitely-generated-homology]
conclusion: lindelof
status: lean
lean: TopologyByExample.ParaLindelofComponents.strong_fg
---
## Statement

Every [strongly paracompact](../properties/strongly-paracompact.md)
space $X$ with [finitely generated total homology](../properties/finitely-generated-homology.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

The free abelian group $H_0(X; \mathbb Z)$ on the path components of
$X$ is finitely generated, so there are finitely many path components.

Take a star-finite open refinement of an arbitrary open cover. In fact,
it suffices that each member of the refinement meet only countably many
others. For each path component select a member meeting it and then all
members reachable from that member by finite chains of intersections.
There are only countably many choices at each step, so this gives a
countable subfamily. Its union is both open and closed, since the remaining
members cover its complement and miss the union. Thus the union contains
the whole path component.

Taking these subfamilies together and enlarging each selected set to
a member of the original cover gives a countable subcover. $\blacksquare$
