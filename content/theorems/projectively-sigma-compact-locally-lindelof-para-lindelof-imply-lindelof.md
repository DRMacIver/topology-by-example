---
name: 'Projectively σ-compact para-Lindelöf spaces with Lindelöf neighbourhoods'
kind: implication
hypotheses: [locally-lindelof, para-lindelof, projectively-sigma-compact]
conclusion: lindelof
status: lean
lean: TopologyByExample.LocallyLindelofSpace.lindelof_of_projectivelySigmaCompact
---
## Statement

Every [locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space that is
[projectively σ-compact](../properties/projectively-sigma-compact.md) is [Lindelöf](../properties/lindelof.md).

## Proof

Take a [discrete quotient realising the Lindelöf degree](locally-lindelof-para-lindelof-discrete-quotient.md).
As a [continuous image](projective-selection-continuous-images.md)
the quotient is projectively σ-compact. It is therefore
[countable](projectively-sigma-compact-discrete-implies-countable.md). Thus the
original space has Lindelöf degree $\aleph_0$. $\blacksquare$
