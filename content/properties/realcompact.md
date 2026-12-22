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

Realcompactness is the natural analogue of [compactness](compact.md) when the unit interval is replaced by the real line as the target of continuous functions. It plays a central role in the theory of rings of continuous functions $C(X)$, where realcompact spaces are precisely those determined up to homeomorphism by their ring of real-valued continuous functions. Every compact [Hausdorff](t2.md) space and every Lindelöf [completely regular](completely-regular.md) Hausdorff space is realcompact, whereas spaces such as the countable ordinals $[0, \omega_1)$ fail to be realcompact because every continuous real-valued function on them extends to a larger space.

## Conventions

- Every realcompact space is
  [completely regular](../theorems/realcompact-implies-completely-regular.md)
  and [Hausdorff](../theorems/realcompact-implies-hausdorff.md).
