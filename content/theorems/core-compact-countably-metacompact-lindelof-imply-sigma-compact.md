---
name: Lindelöf countably metacompact core-compact spaces are σ-compact
kind: implication
hypotheses: [core-compact, countably-metacompact, lindelof]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CoreCompactSpace.sigmaCompact_of_lindelof_countablyMetacompact
---
## Statement

Every [Lindelöf](../properties/lindelof.md)
[countably metacompact](../properties/countably-metacompact.md)
[core-compact](../properties/core-compact.md) space is
[σ-compact](../properties/sigma-compact.md).

## Proof

In fact every closed Lindelöf subset $A$ of a countably metacompact
core-compact space $X$ is σ-compact. We may assume $A$ is nonempty.
Cover $A$ by countably many open sets $U_0,U_1,\ldots$ way below $X$,
using core-compactness and the Lindelöf property. Write
$G_n=\bigcup_{i\le n}U_i$.

The closed sets $A\setminus G_n$ decrease to the empty set. They have
[open supersets](countably-metacompact-decreasing-closed-sets.md)
$W_n$ with empty intersection. The closed sets $A\setminus W_n$
therefore cover $A$. Each lies in $G_n$ and is compact. Indeed,
adjoining its open complement to an open cover gives a cover of
$X$, from which finitely many members cover each of the finitely
many $U_i$ making up $G_n$. Discarding the complement gives the
required finite subcover. Take $A=X$ for the stated result. $\blacksquare$
