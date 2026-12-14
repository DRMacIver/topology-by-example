---
name: Completely regular submetrizable spaces of cardinality at most $2^{\mathfrak{c}}$ are hereditarily realcompact
kind: implication
hypotheses: [submetrizable, completely-regular, cardinality-at-most-2-to-c]
conclusion: hereditarily-realcompact
axioms: []
status: lean
lean: TopologyByExample.SatV3.hereditarilyRealcompactSpace_of_submetrizable
---
## Statement

Every [completely regular](../properties/completely-regular.md)
[submetrizable](../properties/submetrizable.md) space of
[cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md)
is [hereditarily realcompact](../properties/hereditarily-realcompact.md).

## Proof

Each of the three hypotheses passes to every subspace $D$. The restriction of a coarser metrizable topology to $D$ is a coarser metrizable topology on $D$, a subspace of a completely regular space is completely regular, and $D$ has at most as many points as the whole space. By the theorem that [completely regular submetrizable spaces of cardinality at most $2^{\mathfrak c}$ are realcompact](submetrizable-completely-regular-cardinality-at-most-2-to-c-implies-realcompact.md), $D$ is realcompact. $\blacksquare$
