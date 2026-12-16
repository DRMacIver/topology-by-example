---
name: Regular spaces with $G_\delta$ points are strongly KC
kind: implication
hypotheses: [regular, gdelta-points]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.stronglyKC_of_regular_gdeltaPoints
---
## Statement

Every [regular](../properties/regular.md) space with
[$G_\delta$ points](../properties/gdelta-points.md)
is [strongly KC](../properties/strongly-kc.md).

## Proof

Let $A$ be countably compact and $x\notin A$. Write $\{x\}$ as the
intersection of countably many open neighbourhoods $U_n$ of $x$.
By regularity choose closed neighbourhoods $V_n\subseteq U_n$ of $x$.
Their complements cover $A$, so finitely many of the complements suffice.
The intersection of the corresponding $V_n$ is a neighbourhood of $x$
disjoint from $A$. $\blacksquare$
