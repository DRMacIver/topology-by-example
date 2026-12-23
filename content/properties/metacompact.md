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

Metacompactness weakens [paracompactness](paracompact.md) by replacing locally finite open refinements with point-finite ones. It is strong enough that every [countably compact](countably-compact.md) metacompact space is [compact](compact.md) (the Arens–Dugundji theorem), making it a key covering property in compactness arguments. It lies strictly between paracompactness and the [meta-Lindelöf](meta-lindelof.md) property, and unlike paracompactness it does not imply normality even for Hausdorff spaces.
