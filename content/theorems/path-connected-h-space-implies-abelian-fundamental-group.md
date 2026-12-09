---
name: Path-connected H-spaces have abelian fundamental group
kind: implication
hypotheses:
- path-connected
- h-space
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup
---
## Statement

Every [path-connected](../properties/path-connected.md) [H-space](../properties/h-space.md) has [abelian fundamental group](../properties/abelian-fundamental-group.md).

## Proof

The H-space multiplication induces a binary operation on $\pi_1(X, e)$ sharing the homotopy unit with path concatenation and satisfying the interchange law. By the Eckmann--Hilton argument the two operations coincide and are commutative; path-connectedness transports commutativity to every basepoint. $\blacksquare$
