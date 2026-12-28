---
name: A closed discrete obstruction to star-compactness
kind: general
concerns:
  properties: [star-compact]
status: lean
lean: TopologyByExample.NestedSides.not_starCompact_of_closed_discrete
---
## Statement

Let $\mathcal C$ be a nonempty chain of closed sets with nonempty
interiors and empty intersection, with $G\subseteq\operatorname{int}F$
whenever $G\subsetneq F$ in the chain. If some closed discrete set
$D$ meets every member of $\mathcal C$, then the space is not
[star-compact](../properties/star-compact.md).

## Proof

For $F\in\mathcal C$, choose a strictly smaller member $H$ and take
$x\in D\cap H$. Choose $G\in\mathcal C$ missing $x$. Then
$x\in\operatorname{int}F\setminus G$.

By the [disjoint selection argument](nested-closed-sets-disjoint-bands.md),
there is a disjoint family of open sets meeting $D$, each missing
some member of the chain. Every member of the chain contains one
of the selected open sets. Intersect $D$ with the union of these open sets.
This subset of $D$ is still closed, so the
[closed set obstruction](nested-closed-sets-star-compact.md) applies. $\blacksquare$
