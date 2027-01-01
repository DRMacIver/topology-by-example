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
---
Exactly 1,494 combinations of the following twenty-three properties of
[$T_0$](../properties/t0.md) spaces occur. All are realised in ZFC.
The properties fall into four groups.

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

In a $T_0$ space the [specialisation preorder](../glossary/specialisation-preorder.md)
$x\le y\iff x\in\overline{\{y\}}$ is a partial order. This gives a
topological meaning to the order-theoretic properties in the list.

## Examples in ZFC

The examples include individual $T_0$ spaces and constructions using
[disjoint sums](../operators/sum.md),
[open extensions](../operators/open-extension.md),
[closed extensions](../operators/closed-extension.md), [products](../operators/product.md),
[Alexandroff duplicates](../operators/alexandroff-duplicate.md),
[cofinite-point extensions](../operators/cofinite-point.md),
[cofinite layers](../operators/cofinite-layer.md) and
[one-point compactifications](../operators/one-point-compactification.md).

## Compactness and the Baire property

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

In the [Scott space of trees with nested supports](../spaces/support-scott/index.md),
a sequence of maximal points converges to every point. Its tails are
[compact and saturated but have empty intersection](../spaces/support-scott/well-filtered.md).
This [coherent](../spaces/support-scott/coherent.md)
[dcpo](../spaces/support-scott/d-space.md) has a
[countable base](../spaces/support-scott/second-countable.md) and
[fails the Baire property](../spaces/support-scott/baire.md).
It cannot be core-compact. Every coherent core-compact Scott dcpo is
[locally compact](../theorems/coherent-core-compact-scott-d-space-implies-locally-compact.md)
and [sober](../theorems/coherent-core-compact-scott-d-space-implies-sober.md),
and even its [closed subspaces are Baire](../theorems/coherent-scott-closed-baire.md).

This gives eight combinations. Take the [sum](../operators/sum.md) with
a [countably infinite discrete space](../spaces/discrete-naturals/index.md)
or an [uncountable discrete space](../spaces/discrete-reals/index.md).
Both sums are noncompact, and only the first has a countable base.
To obtain the Baire property, adjoin an isolated greatest point by the
[closed extension](../operators/closed-extension.md). To obtain compactness,
adjoin a least point by the [open extension](../operators/open-extension.md).

## First countability and Scott sobriety

Every [directed-complete partial order](../glossary/dcpo.md) whose
[Scott topology](../glossary/scott-topology.md) is first countable and
locally compact is
[sober](../theorems/first-countable-locally-compact-scott-d-space-implies-sober.md).
The key step is to find an
[increasing sequence through any sequence of dense open sets](../theorems/first-countable-locally-compact-scott-chains.md),
starting in any prescribed nonempty open set. Its supremum belongs
to all those opens. This proves the Baire property, also in every
[closed subspace](../theorems/closed-subspace-scott-d-space.md), which
[gives sobriety](../theorems/first-countable-d-space-sobriety-baire.md).

Without first countability there are exactly four combinations for
locally compact Scott dcpos that fail sobriety. They differ in
compactness and the Baire property. [He's dcpo](../spaces/he-dcpo/index.md)
is [locally compact](../spaces/he-dcpo/locally-compact.md),
[not first countable](../spaces/he-dcpo/first-countable.md) and
[not sober](../spaces/he-dcpo/sober.md). It is
[noncompact](../spaces/he-dcpo/compact.md) and
[fails the Baire property](../spaces/he-dcpo/baire.md).

Adjoining an isolated greatest point gives a
[Baire](../theorems/closed-extension-baire.md)
[noncompact](../theorems/closed-extension-compact.md) space. This
[closed extension](../operators/closed-extension.md) preserves
[local compactness](../theorems/closed-extension-locally-compact.md),
the [Scott topology](../theorems/closed-extension-scott.md) of a
[$d$-space](../theorems/closed-extension-d-space.md) and
[failure of sobriety](../theorems/closed-extension-sober.md).
To either space adjoin a least point by the
[open extension](../operators/open-extension.md). This gives a
[compact space](../theorems/open-extension-compact.md) with the
[same answer to the Baire question](../theorems/open-extension-baire.md),
again preserving [local compactness](../theorems/open-extension-locally-compact.md),
the [Scott topology](../theorems/open-extension-scott.md) of a
[$d$-space](../theorems/open-extension-d-space.md) and
[failure of sobriety](../theorems/open-extension-sober.md).
