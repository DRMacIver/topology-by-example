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

Countable metacompactness asks for point-finite open refinements of countable open covers. It is implied by [metacompactness](../theorems/metacompact-implies-countably-metacompact.md) and by [countable paracompactness](../theorems/countably-paracompact-implies-countably-metacompact.md). For [normal](normal.md) spaces it is [equivalent to countable paracompactness](../theorems/normal-countably-metacompact-implies-countably-paracompact.md). In general it is weaker: the [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md) is countably metacompact but not countably paracompact.

For a [σ-discrete](sigma-discrete.md) space with a
[σ-locally finite network](sigma-locally-finite-network.md) it holds exactly when
[every point has compact closure](../theorems/sigma-discrete-network-countable-metacompactness-criterion.md).
