---
name: "Countable closed pseudocharacter"
aliases: ["regular Gδ points"]
role: secondary
counted: false
lean: (TopologyByExample.CountableClosedPseudocharacter X)
lean_invariant: TopologyByExample.CountableClosedPseudocharacter.invariant
forms:
  noun: "countable closed pseudocharacter"
  predicate: "has countable closed pseudocharacter"
  negation: "does not have countable closed pseudocharacter"
  plural: "have countable closed pseudocharacter"
  plural_negation: "do not have countable closed pseudocharacter"
---
## Definition

A space $X$ has **countable closed pseudocharacter** if for every
$x\in X$ there is a countable family $\mathcal U_x$ of open neighbourhoods
of $x$ with
$$\{x\}=\bigcap_{U\in\mathcal U_x}\overline U.$$

## Motivation

A point outside one of the closures has a neighbourhood disjoint from
the corresponding neighbourhood of $x$. Thus the condition includes
[Hausdorff separation](../theorems/countable-closed-pseudocharacter-implies-t2.md). Dropping the closures gives the weaker
requirement of [Gδ points](../theorems/countable-closed-pseudocharacter-implies-gdelta-points.md).
