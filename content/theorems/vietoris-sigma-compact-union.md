---
name: The union of a σ-compact family of compact sets
kind: general
concerns: {properties: [sigma-compact, compact]}
status: lean
lean: TopologyByExample.Projectively.sigmaCompact_union
---
## Statement

Suppose $\mathcal A$ is a [σ-compact](../properties/sigma-compact.md)
family of compact subsets of $Z$ in the
[Vietoris topology](vietoris-continuous-sections.md).
If $\bigcup\mathcal A=Z$, then $Z$ is σ-compact.

## Proof

It suffices to show that any compact subfamily $\mathcal B$ has compact
union. For an open cover of this union, take the sets open in $Z$ by
extending each member to an ambient open set. The conditions
$K\subseteq\bigcup\mathcal F$, for finite subfamilies $\mathcal F$ of
the cover, are open and cover $\mathcal B$ by compactness of each $K$.
Finitely many of these conditions suffice on $\mathcal B$. Combining
their finite selections covers $\bigcup\mathcal B$. $\blacksquare$
