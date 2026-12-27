---
name: Regular strongly Choquet Menger spaces are Alster
kind: implication
hypotheses: [regular, strongly-choquet, menger]
conclusion: alster
status: lean
lean: TopologyByExample.StronglyChoquetSpace.alster_of_menger
---
## Statement

Let $X$ be [regular](../properties/regular.md),
[strongly Choquet](../properties/strongly-choquet.md) and
[Menger](../properties/menger.md). Then $X$ is Alster, meaning
that each family of $G_\delta$ sets covering each compact subset
by finitely many members has a countable subfamily covering $X$.

## Proof

The space is [Lindelöf and $C$-scattered](choquet-menger-c-scattered.md).
Hence it is [paracompact](regular-lindelof-implies-paracompact.md)
and in particular countably metacompact. Apply the
[Alster theorem for $C$-scattered spaces](c-scattered-lindelof-alster.md).
$\blacksquare$
