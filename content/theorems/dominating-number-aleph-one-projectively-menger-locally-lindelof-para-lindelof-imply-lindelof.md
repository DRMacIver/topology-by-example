---
name: 'Projectively Menger para-Lindelöf spaces with Lindelöf neighbourhoods under $\mathfrak d=\aleph_1$'
kind: implication
hypotheses: [locally-lindelof, para-lindelof, projectively-menger]
conclusion: lindelof
axioms: [dominating-number-aleph-one]
status: lean
lean: TopologyByExample.LocallyLindelofSpace.lindelof_of_projectivelyMenger
---
## Statement

Assume [$\mathfrak d=\aleph_1$](../axioms/dominating-number-aleph-one.md).

Every [locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space that is
[projectively Menger](../properties/projectively-menger.md) is [Lindelöf](../properties/lindelof.md).

## Proof

Take a [discrete quotient realising the Lindelöf degree](locally-lindelof-para-lindelof-discrete-quotient.md).
As a [continuous image](projective-selection-continuous-images.md)
the quotient is projectively Menger. It is therefore
[countable](dominating-number-aleph-one-projectively-menger-discrete-implies-countable.md) under this assumption. Thus the
original space has Lindelöf degree $\aleph_0$. $\blacksquare$
