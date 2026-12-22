---
name: Locally relatively compact
aliases: [strongly locally compact]
cross_ids:
  steen-seebach: strongly-locally-compact
  pi-base: P000024
lean: TopologyByExample.LocallyRelativelyCompactSpace X
lean_invariant: TopologyByExample.Homeomorph.locallyRelativelyCompactSpace_iff
definition_note:
  note: >-
    The prose definition is the single field of the class (TopologyByExample.locallyRelativelyCompactSpace_iff); the equivalent forms by closed compact neighbourhoods and by neighbourhood bases are TopologyByExample.locallyRelativelyCompactSpace_iff_closed and _iff_basis.
  lean: [TopologyByExample.locallyRelativelyCompactSpace_iff, TopologyByExample.locallyRelativelyCompactSpace_iff_closed, TopologyByExample.locallyRelativelyCompactSpace_iff_basis]
references:
  - {source: steen-seebach-2e, locator: "p. 20", note: "calls this property \"strongly locally compact\""}
  - {source: engelking, locator: "Section 3.3, p. 148", note: "calls Hausdorff spaces with this property locally compact"}
  - {source: encyclopedia-general-topology, locator: "Article d-5, p. 170", note: "calls Hausdorff spaces with this property locally compact"}
forms:
  adjective: locally relatively compact
  predicate: is locally relatively compact
  negation: is not locally relatively compact
  plural: are locally relatively compact
  plural_negation: are not locally relatively compact
---
## Definition

A space $X$ is **locally relatively compact** if every point of $X$ lies in an
open set whose closure is compact.

A *neighbourhood* of a point $x$ is a set that contains an open set containing
$x$.

Equivalently, every point has a closed compact neighbourhood. If $x \in U$ with
$U$ open and $\overline{U}$ compact, then $\overline{U}$ is one; conversely, if
$K$ is a closed compact neighbourhood of $x$, then $\operatorname{int} K$ is an
open set containing $x$ whose closure is a closed subset of $K$, hence compact.

Equivalently, every point $x$ has a neighbourhood base of sets with compact
closure: every neighbourhood $N$ of $x$ contains a neighbourhood of $x$ with
compact closure. Given a closed compact neighbourhood $K$ of $x$, the set
$N \cap K$ is a neighbourhood of $x$ whose closure is a closed subset of $K$,
hence compact. Conversely, applying the condition to $N = X$ gives a
neighbourhood $M$ of $x$ with $\overline{M}$ compact, and the open set
$\operatorname{int} M$ contains $x$ and has closure inside $\overline{M}$, hence
compact.

## Motivation

Local relative compactness strengthens [weak local compactness](weakly-locally-compact.md) by requiring each point to lie in an open set with compact closure, which is often the form needed when passing to closures or constructing compact exhaustions. For [Hausdorff](t2.md) spaces it coincides with both [local compactness](locally-compact.md) and weak local compactness, so the distinction matters primarily in non-Hausdorff spaces. In non-Hausdorff settings it provides a strong local compactness hypothesis that still guarantees closed compact neighbourhoods.

## Conventions

- This property is also called *strongly locally compact*, and some authors
  call Hausdorff spaces with this property *locally compact*.
- The phrase "locally compact" has three common meanings: every point has a
  compact neighbourhood, which is
  [weakly locally compact](weakly-locally-compact.md) here; every point lies in
  an open set with compact closure, the property defined above; and every point
  has a neighbourhood base of compact sets, which is
  [locally compact](locally-compact.md) here. Each of the last two implies the
  first, since
  [locally relatively compact spaces are weakly locally compact](../theorems/locally-relatively-compact-implies-weakly-locally-compact.md)
  and
  [locally compact spaces are weakly locally compact](../theorems/locally-compact-implies-weakly-locally-compact.md).
  For Hausdorff spaces the three agree:
  [weakly locally compact Hausdorff spaces are regular](../theorems/t2-weakly-locally-compact-implies-regular.md),
  and weakly locally compact regular spaces are both
  [locally relatively compact](../theorems/regular-weakly-locally-compact-implies-locally-relatively-compact.md)
  and [locally compact](../theorems/regular-weakly-locally-compact-implies-locally-compact.md).
