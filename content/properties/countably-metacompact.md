---
name: Countably metacompact
role: main
aliases: []
cross_ids:
  steen-seebach: countably-metacompact
  pi-base: P000033
lean: TopologyByExample.CountablyMetacompactSpace X
lean_invariant: TopologyByExample.Homeomorph.countablyMetacompactSpace_iff
definition_note:
  note: The definition is the single field of the class.
  lean: [TopologyByExample.countablyMetacompactSpace_iff]
references:
  - {source: steen-seebach-2e, locator: "Part I, p. 23", note: "definition"}
forms:
  adjective: countably metacompact
  predicate: is countably metacompact
  negation: is not countably metacompact
  plural: are countably metacompact
  plural_negation: are not countably metacompact
---
## Definition

A family $\mathcal{V}$ of subsets of a space $X$ is *point finite* if every
point of $X$ belongs to only finitely many members of $\mathcal{V}$. A family
$\mathcal{V}$ *refines* a family $\mathcal{U}$ if every member of $\mathcal{V}$
is contained in some member of $\mathcal{U}$.

A space $X$ is **countably metacompact** if every countable open cover of $X$
is refined by a point-finite open cover of $X$.

## Motivation

Countable metacompactness is the countable-cover analogue of [metacompactness](metacompact.md) and a natural weakening of [countable paracompactness](countably-paracompact.md). For [normal](normal.md) spaces, Dowker's theorem shows that countable metacompactness is equivalent to countable paracompactness, and both are equivalent to the normality of the product $X \times [0, 1]$. Outside the normal setting, countable metacompactness is strictly weaker and provides a finer measure of covering tameness for countable covers.
