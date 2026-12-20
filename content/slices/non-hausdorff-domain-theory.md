---
name: Non-Hausdorff topology and domain theory
ambient:
- t0
properties:
- t-d
- t1
- kc-space
- t2
- d-space
- well-filtered
- sober
- alexandrov
- scott
- b-space
- c-space
- core-compact
- compact
- locally-compact
- compact-open-basis
- coherent
- noetherian
- zero-dimensional
- finite
- countable
- first-countable
- second-countable
- baire
order: 11
sparse:
  witnesses: certificates/non-hausdorff-domain-theory/witnesses.json
  allow_unresolved: true
---
This work-in-progress collection investigates twenty-three properties of
[$T_0$](../properties/t0.md) topological spaces central to non-Hausdorff topology, domain theory,
semantics of computation and spectral duality, organised into four groups:

- seven separation and sobriety properties: [$T_D$](../properties/t-d.md),
  [$T_1$](../properties/t1.md), [KC-space](../properties/kc-space.md),
  [Hausdorff](../properties/t2.md), [d-space](../properties/d-space.md),
  [well-filtered](../properties/well-filtered.md) and [sober](../properties/sober.md);
- five order and domain-theoretic properties: [Alexandrov](../properties/alexandrov.md),
  [Scott topology](../properties/scott.md), [B-space](../properties/b-space.md),
  [C-space](../properties/c-space.md) and [core-compact](../properties/core-compact.md);
- six non-Hausdorff compactness and duality properties: [compact](../properties/compact.md),
  [locally compact](../properties/locally-compact.md),
  [compact-open basis](../properties/compact-open-basis.md),
  [coherent](../properties/coherent.md), [Noetherian](../properties/noetherian.md) and
  [zero-dimensional](../properties/zero-dimensional.md);
- five size, countability and completeness properties: [finite](../properties/finite.md),
  [countable](../properties/countable.md), [first countable](../properties/first-countable.md),
  [second countable](../properties/second-countable.md) and [Baire](../properties/baire.md).

Under the ambient $T_0$ axiom, the specialisation preorder $x \le_\tau y \iff x \in \overline{\{y\}}$
is a partial order, and every property in this study is a pure topological invariant. Implications
among these twenty-three properties restrict every $T_0$ space to a cover of 1,506 candidate
combinations.

## Examples in ZFC

In ZFC, 1,486 of the 1,506 candidate combinations are realised by the examples listed below,
including individual $T_0$ spaces and constructions using [disjoint sums](../operators/sum.md),
[open extensions](../operators/open-extension.md),
[closed extensions](../operators/closed-extension.md), [products](../operators/product.md),
[Alexandroff duplicates](../operators/alexandroff-duplicate.md),
[cofinite-point extensions](../operators/cofinite-point.md),
[cofinite layers](../operators/cofinite-layer.md) and
[one-point compactifications](../operators/one-point-compactification.md). Every pairwise
combination of properties is settled, and the finite, Hausdorff, Alexandrov, algebraic domain,
continuous domain, spectral, stably compact and Noetherian classes are completely classified.

## Status of the classification

In the [finite lower Vietoris space of the query cylinder](../spaces/finite-lower-query-cylinder/index.md),
union witnesses coherence. The space is countable, second countable and
core-compact, yet fails local compactness. An increasing sequence of finite
sets with infinite union has no upper bound.

The [ultrafilter lift space](../spaces/lift-hull/index.md) shows how the
same compactness properties can occur in a $T_1$ space, where every
directed set in the specialisation order is a singleton. Its compact
subsets are hereditarily compact. This allows a
[compact example](../spaces/compact-lift-hull/index.md) as well.
Both the [original space](../spaces/lift-hull/baire.md) and its
[compact extension](../theorems/cofinite-point-baire.md) fail the
[Baire property](../properties/baire.md). Adjoining a
[cofinite layer](../operators/cofinite-layer.md) gives Baire examples
with the same compactness properties.

The 20 remaining combinations all require the Scott topology of a
directed complete partial order and failure of well-filteredness.

- Eight require coherence and first countability but fail core-compactness.
- Four require coherence and core-compactness but fail local compactness.
- Eight require local compactness. Four of these require coherence and
  four require first countability.

For a dcpo with its Scott topology, coherence, first countability and
core-compactness together [force sobriety](../theorems/first-countable-coherent-core-compact-scott-d-space-implies-sober.md).

These questions are related even when no single example can answer two of them.
Among the first eight combinations, an example with a countable base
would also give one without a countable base. Take its
[sum](../operators/sum.md) with an [uncountable discrete space](../spaces/discrete-reals/index.md)
and, if compactness is required, adjoin a least point by the
[open extension](../operators/open-extension.md).

Among the other twelve, a non-Baire example would give a Baire example
with all other answers unchanged. In the
[closed extension](../operators/closed-extension.md) the added point is
open and dense, so the space is [Baire](../theorems/closed-extension-baire.md).
The extension preserves the [Scott topology](../theorems/closed-extension-scott.md)
of a dcpo and reflects [well-filteredness](../theorems/closed-extension-well-filtered.md).
These twenty gaps in the classification may have answers in the literature.
