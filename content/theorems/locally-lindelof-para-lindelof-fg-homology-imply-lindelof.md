---
name: 'Finitely generated homology in locally Lindelöf para-Lindelöf spaces'
kind: implication
hypotheses: [locally-lindelof, para-lindelof, finitely-generated-homology]
conclusion: lindelof
status: lean
lean: TopologyByExample.LocallyLindelofSpace.lindelof_of_fg
---
## Statement

Every [locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space $X$ with
[finitely generated total homology](../properties/finitely-generated-homology.md) is
[Lindelöf](../properties/lindelof.md).

## Proof

The path components index a basis of the finitely generated
free abelian group $H_0(X;\mathbb Z)$.
Thus there are finitely many path components. Apply the
[path component criterion](locally-lindelof-para-lindelof-path-components.md). $\blacksquare$
