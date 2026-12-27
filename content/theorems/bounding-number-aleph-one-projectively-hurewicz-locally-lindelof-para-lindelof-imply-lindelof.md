---
name: 'Projectively Hurewicz para-Lindelöf spaces with Lindelöf neighbourhoods under $\mathfrak b=\aleph_1$'
kind: implication
hypotheses: [locally-lindelof, para-lindelof, projectively-hurewicz]
conclusion: lindelof
axioms: [bounding-number-aleph-one]
status: lean
lean: TopologyByExample.LocallyLindelofSpace.lindelof_of_projectivelyHurewicz
---
## Statement

Assume [$\mathfrak b=\aleph_1$](../axioms/bounding-number-aleph-one.md).

Every [locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space that is
[projectively Hurewicz](../properties/projectively-hurewicz.md) is [Lindelöf](../properties/lindelof.md).

## Proof

Take a [discrete quotient realising the Lindelöf degree](locally-lindelof-para-lindelof-discrete-quotient.md).
As a [continuous image](projective-selection-continuous-images.md)
the quotient is projectively Hurewicz. It is therefore
[countable](bounding-number-aleph-one-projectively-hurewicz-discrete-implies-countable.md) under this assumption. Thus the
original space has Lindelöf degree $\aleph_0$. $\blacksquare$
