---
name: Homogeneous non-totally-disconnected subspaces of the real line admit a topological group structure
kind: implication
hypotheses:
- embeddable-in-real-line
- homogeneous
- ~totally-disconnected
conclusion: admits-topological-group-structure
status: lean
lean: TopologyByExample.PolishSpaces.embeddableInRealLine_homogeneous_not_totallyDisconnected_admitsTopologicalGroupStructure
---
## Statement

Every [homogeneous](../properties/homogeneous.md) space that is [embeddable in the real line](../properties/embeddable-in-real-line.md) and not [totally disconnected](../properties/totally-disconnected.md) [admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

The space is homeomorphic to $D \times \mathbb{R}$ for a nonempty countable discrete space $D$. Giving $D$ a cyclic or integer group structure yields a compatible topological group structure on $D \times \mathbb{R}$. $\blacksquare$
