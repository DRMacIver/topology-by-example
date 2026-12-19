---
name: Unique sequential limits in extremally disconnected hereditarily paracompact spaces
kind: implication
hypotheses: [extremally-disconnected, hereditarily-paracompact, unique-sequential-limits]
conclusion: anticompact
status: lean
lean: TopologyByExample.StoneClasses.anticompact
---
## Statement

An [extremally disconnected](../properties/extremally-disconnected.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
space with [unique sequential limits](../properties/unique-sequential-limits.md)
is [anticompact](../properties/anticompact.md).

## Proof

Let $K$ be compact. Every subset of $K$ is
[compact](extremally-disconnected-hereditarily-paracompact-implies-coherent.md),
so $K$ is Noetherian. It inherits unique sequential limits because
convergence in $K$ implies convergence in the ambient space.
Hence $K$ is [finite](noetherian-unique-sequential-limits-implies-finite.md).
$\blacksquare$
