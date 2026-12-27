---
name: 'Projectively Rothberger para-Lindelöf spaces with Lindelöf neighbourhoods under $\operatorname{cov}(\mathcal M)=\aleph_1$'
kind: implication
hypotheses: [locally-lindelof, para-lindelof, projectively-rothberger]
conclusion: lindelof
axioms: [meagre-covering-aleph-one]
status: lean
lean: TopologyByExample.LocallyLindelofSpace.lindelof_of_projectivelyRothberger
---
## Statement

Assume [$\operatorname{cov}(\mathcal M)=\aleph_1$](../axioms/meagre-covering-aleph-one.md).

Every [locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space that is
[projectively Rothberger](../properties/projectively-rothberger.md) is [Lindelöf](../properties/lindelof.md).

## Proof

Take a [discrete quotient realising the Lindelöf degree](locally-lindelof-para-lindelof-discrete-quotient.md).
As a [continuous image](projective-selection-continuous-images.md)
the quotient is projectively Rothberger. It is therefore
[countable](meagre-covering-aleph-one-projectively-rothberger-discrete-implies-countable.md) under this assumption. Thus the
original space has Lindelöf degree $\aleph_0$. $\blacksquare$
