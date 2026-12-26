---
name: 'Submaximal spaces of countable $\pi$-character have dense isolated points'
kind: implication
hypotheses: [countable-pi-character, submaximal]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.SubmaximalSpace.denseIsolated_of_countablePiCharacter
---
## Statement

Every [submaximal](../properties/submaximal.md) space of
[countable $\pi$-character](../properties/countable-pi-character.md)
has [dense isolated points](../properties/dense-isolated-points.md).

## Proof

If some nonempty open set contained no isolated points, the
[local construction for resolvability](countable-pi-character-crowded-implies-resolvable.md)
would give disjoint nonempty sets $A,B$ with the same closure.
By [submaximality](submaximal-iff-locally-closed.md) the set $A$ is
locally closed, hence open in this common closure. But $B$ is dense in
the common closure and so must meet $A$. $\blacksquare$
