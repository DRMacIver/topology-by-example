---
name: 'Vanishing Euler characteristic in locally Lindelöf para-Lindelöf spaces'
kind: implication
hypotheses: [locally-lindelof, para-lindelof, euler-characteristic-zero]
conclusion: lindelof
status: lean
lean: TopologyByExample.LocallyLindelofSpace.lindelof_of_euler
---
## Statement

Every [locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space $X$ with
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md) is
[Lindelöf](../properties/lindelof.md).

## Proof

The hypothesis includes finite dimension of $H_0(X;\mathbb Q)$,
which has a basis indexed by the path components.
Thus there are finitely many path components. Apply the
[path component criterion](locally-lindelof-para-lindelof-path-components.md). $\blacksquare$
