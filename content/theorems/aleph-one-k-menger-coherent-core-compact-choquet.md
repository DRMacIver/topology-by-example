---
name: The strong Choquet game on nowhere locally compact $k$-Menger coherent core-compact $d$-spaces of size $\aleph_1$
kind: implication
hypotheses: [cardinality-aleph-one, core-compact, coherent, d-space, k-menger, nowhere-locally-compact]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.StronglyChoquetSpace.of_kMenger_alephOne
---
## Statement

Let $X$ be a [core-compact](../properties/core-compact.md)
[coherent](../properties/coherent.md) [$d$-space](../properties/d-space.md)
of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md).
If $X$ is [$k$-Menger](../properties/k-menger.md) and
[nowhere locally compact](../properties/nowhere-locally-compact.md),
then $X$ is [strongly Choquet](../properties/strongly-choquet.md).

## Proof

Use core compactness to reply to a marked point in an open set $U$
with an open neighbourhood $V$ of that point satisfying $V\ll U$.
The replies satisfy $V_{n+1}\ll V_n$.

If the replies had empty intersection, choosing finitely many points
from each would always give a
[compact union](aleph-one-compact-finite-selections.md). By the
[$k$-Menger property](k-menger-finite-selections-compact-bound.md)
some $V_n$ would then lie in a compact set. But $V_n$ is nonempty
and open, and every compact set has empty interior. Thus the replies
have a common point. $\blacksquare$
