---
name: Metacompact
role: main
aliases: []
cross_ids:
  steen-seebach: metacompact
  pi-base: P000031
lean: TopologyByExample.MetacompactSpace X
lean_invariant: TopologyByExample.Homeomorph.metacompactSpace_iff
definition_note:
  note: The definition is the single field of the class.
  lean: [TopologyByExample.metacompactSpace_iff]
references:
  - {source: steen-seebach-2e, locator: "Part I, p. 23", note: "definition"}
forms:
  adjective: metacompact
  predicate: is metacompact
  negation: is not metacompact
  plural: are metacompact
  plural_negation: are not metacompact
---
## Definition

A family $\mathcal{V}$ of subsets of a space $X$ is *point finite* if every
point of $X$ belongs to only finitely many members of $\mathcal{V}$. A family
$\mathcal{V}$ *refines* a family $\mathcal{U}$ if every member of $\mathcal{V}$
is contained in some member of $\mathcal{U}$.

A space $X$ is **metacompact** if every open cover of $X$ is refined by a
point-finite open cover of $X$.

## Motivation

Metacompactness replaces the locally finite refinements of [paracompactness](../theorems/paracompact-implies-metacompact.md) by point-finite ones. This is enough for some of the same conclusions: a [countably compact metacompact space is compact](../theorems/metacompact-countably-compact-implies-compact.md), and a [separable metacompact space is Lindelöf](../theorems/separable-metacompact-implies-lindelof.md). It is not enough for separation. Every [σ-compact Hausdorff](../theorems/sigma-compact-t2-implies-metacompact.md) space is metacompact, but it need not be normal, as the [Golomb space](../spaces/golomb-space/index.md) shows.
