---
name: 'Projectively γ para-Lindelöf spaces with Lindelöf neighbourhoods under $\mathfrak t=\aleph_1$'
kind: implication
hypotheses: [locally-lindelof, para-lindelof, projectively-gamma]
conclusion: lindelof
axioms: [tower-number-aleph-one]
status: lean
lean: TopologyByExample.LocallyLindelofSpace.lindelof_of_projectivelyGamma
---
## Statement

Assume [$\mathfrak t=\aleph_1$](../axioms/tower-number-aleph-one.md).

Every [locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space that is
[projectively γ](../properties/projectively-gamma.md) is [Lindelöf](../properties/lindelof.md).

## Proof

Take a [discrete quotient realising the Lindelöf degree](locally-lindelof-para-lindelof-discrete-quotient.md).
As a [continuous image](projective-selection-continuous-images.md)
the quotient is projectively γ. It is therefore
[countable](tower-number-aleph-one-projectively-gamma-discrete-implies-countable.md) under this assumption. Thus the
original space has Lindelöf degree $\aleph_0$. $\blacksquare$
