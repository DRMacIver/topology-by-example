---
name: Well-based punctiform pseudocompact topological groups are second countable
kind: implication
hypotheses:
  - admits-topological-group-structure
  - well-based
  - punctiform
  - pseudocompact
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountable_of_topGroup_wellBased_punctiform_pseudocompact
---
## Statement

Every [well-based](../properties/well-based.md), [punctiform](../properties/punctiform.md), [pseudocompact](../properties/pseudocompact.md) space that [admits a topological group structure](../properties/admits-topological-group-structure.md) is [second countable](../properties/second-countable.md).

## Proof

Equip $X$ with a compatible topological group structure with identity $1$. As in the proof that [well-based, punctiform, pseudocompact topological groups are compact](admits-topological-group-structure-well-based-punctiform-pseudocompact-implies-compact.md), $X$ is T₁, completely regular, regular, and Hausdorff.

*Case 1: the neighbourhood filter at $1$ is countably generated.* By left translation, $X$ is first countable and therefore [pseudometrizable](first-countable-admits-group-structure-implies-pseudometrizable.md). Since $X$ is also [compact](admits-topological-group-structure-well-based-punctiform-pseudocompact-implies-compact.md), it is Lindelöf (in particular weakly Lindelöf), so it is [second countable](pseudometrizable-weakly-lindelof-implies-second-countable.md).

*Case 2: the neighbourhood filter at $1$ is not countably generated.* Fixing a well-ordered decreasing neighbourhood base $(B_i)_{i \in I}$ at $1$, every countable subset of $I$ is bounded above (otherwise it would yield a countable neighbourhood base at $1$), so every countable intersection of neighbourhoods of $1$ is a neighbourhood of $1$. By left translation, $X$ is a [P-space](../properties/p-space.md), hence [finite](p-space-regular-hausdorff-pseudocompact-implies-finite.md), and every finite space is second countable. $\blacksquare$
