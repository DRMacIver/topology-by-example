---
name: Projectively σ-compact strongly paracompact spaces are Lindelöf
kind: implication
hypotheses: [strongly-paracompact, projectively-sigma-compact]
conclusion: lindelof
status: lean
lean: TopologyByExample.StronglyParacompactSpace.lindelof_of_projectivelySigmaCompact
---
## Statement

Every [projectively σ-compact](../properties/projectively-sigma-compact.md)
[strongly paracompact](../properties/strongly-paracompact.md) space is
[Lindelöf](../properties/lindelof.md).

## Proof

Give the range of a locally constant map the discrete topology.
The map onto this range is continuous, so the range is
[projectively σ-compact](projective-selection-continuous-images.md).
It is therefore [countable](projectively-sigma-compact-discrete-implies-countable.md).
The [discrete image criterion](strongly-paracompact-discrete-images.md)
gives the result. $\blacksquare$

This applies in particular to strongly paracompact spaces that are
[pseudocompact](pseudocompact-implies-projectively-sigma-compact.md)
or [functionally countable](functionally-countable-implies-projectively-sigma-compact.md).
