---
name: Strong paracompactness and vanishing Euler characteristic imply Lindelöfness
kind: implication
hypotheses: [strongly-paracompact, euler-characteristic-zero]
conclusion: lindelof
status: lean
lean: TopologyByExample.ParaLindelofComponents.strong_euler
---
## Statement

Every [strongly paracompact](../properties/strongly-paracompact.md)
space $X$ with [vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

The rational homology group $H_0(X; \mathbb Q)$ has finite dimension
and a basis indexed by the path components of $X$. There are therefore
only finitely many path components. Every open cover has a star-finite
open refinement, so the
[argument with chains of intersections](strongly-paracompact-fg-homology-implies-lindelof.md)
gives a countable subcover. $\blacksquare$
