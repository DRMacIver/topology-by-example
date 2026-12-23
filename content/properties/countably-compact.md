---
name: Countably compact
aliases: []
cross_ids:
  steen-seebach: countably-compact
  pi-base: P000019
  mathlib: CountablyCompactSpace
lean: CountablyCompactSpace X
lean_invariant: TopologyByExample.Homeomorph.countablyCompactSpace_iff
definition_note:
  note: >-
    The prose defines countable compactness by countable open covers; the formal definition says
    that every countably generated proper filter has a cluster point. They agree: for the whole
    space, isCountablyCompact_univ_iff identifies CountablyCompactSpace X with IsCountablyCompact
    univ, and isCountablyCompact_iff_countable_open_cover shows that this is the finite subcover
    property for countable open covers. The page's sequence form is isCountablyCompact_iff_seq_clusterPt.
  lean: [isCountablyCompact_univ_iff, isCountablyCompact_iff_countable_open_cover, isCountablyCompact_iff_seq_clusterPt]
references:
  - {source: engelking, locator: "Section 3.10", note: "includes the Hausdorff property in the definition of a countably compact space"}
forms:
  adjective: countably compact
  predicate: is countably compact
  negation: is not countably compact
  plural: are countably compact
  plural_negation: are not countably compact
---
## Definition

A space $X$ is **countably compact** if every countable open cover of $X$ has a
finite subcover.

Equivalently, every sequence $x_0, x_1, x_2, \dots$ in $X$ has a *cluster
point*: a point $y$ such that every neighbourhood of $y$ contains $x_n$ for
infinitely many $n$.

- Suppose that some sequence $(x_n)$ has no cluster point. For each $m$ let
  $U_m$ be the set of points $y$ having an open neighbourhood that contains
  $x_n$ for no $n \ge m$. Each $U_m$ is open and $U_0 \subseteq U_1 \subseteq \cdots$.
  The $U_m$ cover $X$, since every point has a neighbourhood containing only
  finitely many terms. The union of any finite subfamily is contained in a
  single $U_m$ (using $U_0$ for the empty subfamily), which does not contain
  $x_m$. So the countable open cover $\{U_m\}$ has no finite subcover.
- Conversely, suppose that a countable open cover of $X$ has no finite
  subcover. Such a cover cannot be finite, so it can be enumerated as
  $U_0, U_1, \dots$. For each $n$ choose $x_n \notin U_0 \cup \dots \cup U_n$.
  A point $y \in X$ lies in some $U_m$, which is a neighbourhood of $y$
  containing $x_n$ for no $n \ge m$; so $y$ is not a cluster point of $(x_n)$.

Equivalently, every countable family of closed sets with the
[finite intersection property](compact.md) has nonempty intersection: pass to
complements.

## Motivation

Countable compactness asks for finite subcovers of countable open covers only. It is implied by [compactness](../theorems/compact-implies-countably-compact.md) and by [sequential compactness](../theorems/sequentially-compact-implies-countably-compact.md), and it implies [pseudocompactness](../theorems/countably-compact-implies-pseudocompact.md). The [ordinal space $\omega_1$](../spaces/omega-one/index.md) is countably compact but not compact. A covering property bridges the gap: a countably compact space is compact if it is [Lindelöf](../theorems/lindelof-countably-compact-implies-compact.md), or merely [metacompact](../theorems/metacompact-countably-compact-implies-compact.md).

## Conventions

- Some authors additionally require a countably compact space to be Hausdorff.
- The condition that every infinite subset has an accumulation point is
  [limit point compactness](limit-point-compact.md).
  [Countably compact spaces are limit point compact](../theorems/countably-compact-implies-limit-point-compact.md),
  and [limit point compact T₁ spaces are countably compact](../theorems/t1-limit-point-compact-implies-countably-compact.md),
  so the two properties agree for T₁ spaces. In general they differ:
  $\mathbb{N} \times \{0, 1\}$, with the open sets $U \times \{0, 1\}$ for
  $U \subseteq \mathbb{N}$, is limit point compact, since $(n, 1 - i)$ is an
  accumulation point of any set containing $(n, i)$, but the countable open
  cover by the sets $\{n\} \times \{0, 1\}$ has no finite subcover.
