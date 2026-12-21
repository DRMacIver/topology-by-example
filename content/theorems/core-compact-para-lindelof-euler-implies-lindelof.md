---
name: Core compactness and vanishing Euler characteristic in para-Lindelöf spaces
kind: implication
hypotheses: [core-compact, para-lindelof, euler-characteristic-zero]
conclusion: lindelof
status: lean
lean: TopologyByExample.ParaLindelofComponents.core_euler
---
## Statement

Every [core-compact](../properties/core-compact.md)
[para-Lindelöf](../properties/para-lindelof.md) space $X$ with
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

There are finitely many path components, since they index a basis of
the finite-dimensional vector space $H_0(X; \mathbb Q)$. The
[argument for finitely generated homology](core-compact-para-lindelof-fg-homology-implies-lindelof.md)
uses only this finiteness to obtain a countable subcover of any open
cover. $\blacksquare$
