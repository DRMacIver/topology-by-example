---
name: "Regular $G_\\delta$-diagonal"
role: secondary
counted: false
lean: (TopologyByExample.RegularGDeltaDiagonal X)
lean_invariant: TopologyByExample.RegularGDeltaDiagonal.invariant
forms:
  noun: "a regular $G_\\delta$-diagonal"
  predicate: "has a regular $G_\\delta$-diagonal"
  negation: "does not have a regular $G_\\delta$-diagonal"
  plural: "have a regular $G_\\delta$-diagonal"
  plural_negation: "do not have a regular $G_\\delta$-diagonal"
---
## Definition

A space $X$ has a **regular $G_\delta$-diagonal** if there is a
countable family $\mathcal U$ of open neighbourhoods of the diagonal
$\Delta_X$ in $X\times X$ such that
$$\Delta_X=\bigcap_{U\in\mathcal U}\overline U.$$

## Motivation

The closures allow an off-diagonal pair to be separated from a whole
neighbourhood of the diagonal by an open rectangle. Taking sections at
individual points also gives
[countable closed pseudocharacter](../theorems/regular-gdelta-diagonal-implies-countable-closed-pseudocharacter.md).
