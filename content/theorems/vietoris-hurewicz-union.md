---
name: The union of a Hurewicz family of compact sets
kind: general
concerns: {properties: [hurewicz, compact]}
status: lean
lean: TopologyByExample.Projectively.hurewicz_union
---
## Statement

Let $\mathcal A$ be a [Hurewicz](../properties/hurewicz.md) family of
compact sets in the [Vietoris topology](vietoris-continuous-sections.md)
on $\mathcal K(Z)$. If $\bigcup\mathcal A=Z$, then $Z$ is Hurewicz.

## Proof

For open covers $(\mathcal U_n)$ of $Z$, use the open covers
$V_n(\mathcal F)$ of $\mathcal A$ from the
[Menger argument](vietoris-menger-union.md), indexed by the finite
subfamilies $\mathcal F$ of $\mathcal U_n$. By
[indexed Hurewicz selection](hurewicz-indexed-selections.md)
we may choose finitely many indices in each round so that every
$K\in\mathcal A$ belongs to a chosen set in every sufficiently late
round. Combining the corresponding families in each round covers
every point of $K$ in all those rounds. These finite selections give
eventual coverage of $Z$. $\blacksquare$
