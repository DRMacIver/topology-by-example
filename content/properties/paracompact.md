---
name: Paracompact
aliases: []
cross_ids:
  steen-seebach: paracompact
  pi-base: P000030
  mathlib: ParacompactSpace
lean: ParacompactSpace X
lean_invariant: TopologyByExample.Homeomorph.paracompactSpace_iff
definition_note:
  note: >-
    The class quantifies over covers indexed by a type in the universe of X; TopologyByExample.paracompactSpace_iff_sets states it with covers by sets, as the prose does.
  lean: [TopologyByExample.paracompactSpace_iff_sets]
references:
  - {source: willard, locator: "20.6", note: "requires paracompact spaces to be Hausdorff"}
  - {source: engelking, locator: "Section 5.1, p. 299", note: "requires paracompact spaces to be Hausdorff"}
  - {source: encyclopedia-general-topology, locator: "Article d-12", note: "requires paracompact spaces to be Hausdorff"}
forms:
  adjective: paracompact
  predicate: is paracompact
  negation: is not paracompact
  plural: are paracompact
  plural_negation: are not paracompact
---
## Definition

A family $\mathcal{V}$ of subsets of a space $X$ is *locally finite* if every
point of $X$ has a neighbourhood that meets only finitely many members of
$\mathcal{V}$. A family $\mathcal{V}$ *refines* a family $\mathcal{U}$ if every
member of $\mathcal{V}$ is contained in some member of $\mathcal{U}$.

A space $X$ is **paracompact** if every open cover of $X$ is refined by a
locally finite open cover of $X$.

## Motivation

Paracompactness is the common generalisation of [compactness](../theorems/compact-implies-paracompact.md)
and [metrizability](../theorems/metrizable-implies-paracompact.md) (Stone's
theorem) that retains enough control over open covers to construct partitions
of unity and glue local data into global objects. Every
[paracompact Hausdorff space is normal](../theorems/paracompact-t2-implies-normal.md),
making paracompactness a standard setting for differential topology and
metrization theory. Unlike compactness, it is not preserved by finite products:
the [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is paracompact,
whereas the [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md) is not.

## Conventions

- Most authors also require paracompact spaces to be Hausdorff.
