---
name: Countably paracompact
aliases: []
cross_ids:
  steen-seebach: countably-paracompact
  pi-base: P000032
lean: TopologyByExample.CountablyParacompactSpace X
lean_invariant: TopologyByExample.Homeomorph.countablyParacompactSpace_iff
definition_note:
  note: >-
    The prose definition is the single field of the class, so the two agree by unfolding.
  lean: [TopologyByExample.countablyParacompactSpace_iff]
references:
  - {source: encyclopedia-general-topology, locator: "Article d-14, p. 202", note: "definition"}
  - {source: engelking, locator: "Section 5.2, p. 316", note: "requires countably paracompact spaces to be Hausdorff"}
forms:
  adjective: countably paracompact
  predicate: is countably paracompact
  negation: is not countably paracompact
  plural: are countably paracompact
  plural_negation: are not countably paracompact
---
## Definition

A family $\mathcal{V}$ of subsets of a space $X$ is *locally finite* if every
point of $X$ has a neighbourhood that meets only finitely many members of
$\mathcal{V}$. A family $\mathcal{V}$ *refines* a family $\mathcal{U}$ if every
member of $\mathcal{V}$ is contained in some member of $\mathcal{U}$.

A space $X$ is **countably paracompact** if every countable open cover of $X$
is refined by a locally finite open cover of $X$.

## Motivation

Countable paracompactness weakens [paracompactness](paracompact.md) to countable open covers and strengthens [countable metacompactness](countably-metacompact.md). Its central role in general topology stems from Dowker's theorem: a [normal Hausdorff](normal-hausdorff.md) space $X$ is countably paracompact if and only if $X \times [0, 1]$ is normal. Normal Hausdorff spaces that fail to be countably paracompact are [Dowker spaces](dowker.md), whose construction was a major open problem for two decades.

## Conventions

- Some authors also require countably paracompact spaces to be Hausdorff.
