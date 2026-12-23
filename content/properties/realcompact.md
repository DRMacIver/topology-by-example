---
name: Realcompact
aliases: []
role: secondary
cross_ids:
  pi-base: P000162
lean: TopologyByExample.RealcompactSpace X
lean_invariant: TopologyByExample.Homeomorph.realcompactSpace_iff
definition_note:
  note: The class uses the closedness and embedding property of the evaluation map
    into the product of real lines indexed by continuous real functions. The displayed
    definition is equivalent by the closed-embedding characterization.
  lean:
  - TopologyByExample.realcompactSpace_iff_exists_closedEmbedding
references:
- source: gillman-jerison
  locator: Sections 5.9 and 11.12
forms:
  adjective: realcompact
  predicate: is realcompact
  negation: is not realcompact
  plural: are realcompact
  plural_negation: are not realcompact
---
## Definition

A space $X$ is **realcompact** if it is homeomorphic to a closed subspace of a
product $\mathbb{R}^J$ of copies of $\mathbb{R}$ with the product topology.

A *closed embedding* is a continuous map that is a homeomorphism onto a closed
subspace of its codomain. Equivalently, the evaluation map
$e : X \to \mathbb{R}^{C(X, \mathbb{R})}$ defined by $e(x)(f) = f(x)$, where
$C(X, \mathbb{R})$ is the set of continuous functions from $X$ to $\mathbb{R}$,
is a closed embedding, by the theorem on
[realcompactness and the evaluation embedding](../theorems/realcompact-evaluation-criterion.md).

## Motivation

Realcompact spaces are the closed subspaces of powers of the real line, just as compact Hausdorff spaces are the closed subspaces of powers of the unit interval. Every [compact Hausdorff](../theorems/compact-hausdorff-implies-realcompact.md) space is realcompact. For Hausdorff spaces compactness splits into two parts, since a [realcompact pseudocompact space is compact](../theorems/realcompact-pseudocompact-implies-compact.md). The [ordinal space $\omega_1$](../spaces/omega-one/index.md) is pseudocompact and not compact, so it is not realcompact. Every realcompact space is [Dieudonné complete](../theorems/realcompact-implies-dieudonne-complete.md), and every [Lindelöf](lindelof.md) Tychonoff space is realcompact.

## Conventions

- Every realcompact space is
  [completely regular](../theorems/realcompact-implies-completely-regular.md)
  and [Hausdorff](../theorems/realcompact-implies-hausdorff.md).
