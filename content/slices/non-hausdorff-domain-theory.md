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
- quasi-metrizable
- completely-quasi-metrizable
- convergently-strongly-choquet
- quasi-polish
order: 11
sparse:
  witnesses: certificates/non-hausdorff-domain-theory/witnesses-27.json
  conditional_recipes:
  - recipe: luzin-tagged-products
    axioms: [exists-luzin-set]
  - recipe: open-extension(luzin-tagged-products)
    axioms: [exists-luzin-set]
  - recipe: sum(luzin-tagged-products, rooted-fork)
    axioms: [exists-luzin-set]
  - recipe: open-extension(sum(luzin-tagged-products, rooted-fork))
    axioms: [exists-luzin-set]
---
There are 1,969 combinations of the following twenty-seven properties
of [$T_0$](../properties/t0.md) spaces with examples in ZFC. For each
of four further combinations, the existence of an example is independent
of ZFC, assuming its consistency. All four occur if
[a Luzin set exists](../axioms/exists-luzin-set.md). None occurs under
[Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).
No other combinations are possible.

- The seven separation and sobriety properties are [$T_D$](../properties/t-d.md),
  [$T_1$](../properties/t1.md), [KC-space](../properties/kc-space.md),
  [Hausdorff](../properties/t2.md), [d-space](../properties/d-space.md),
  [well-filtered](../properties/well-filtered.md) and [sober](../properties/sober.md).
- The five order and domain-theoretic properties are [Alexandrov](../properties/alexandrov.md),
  [Scott topology](../properties/scott.md), [B-space](../properties/b-space.md),
  [C-space](../properties/c-space.md) and [core-compact](../properties/core-compact.md).
- The six compactness and duality properties are [compact](../properties/compact.md),
  [locally compact](../properties/locally-compact.md),
  [compact-open basis](../properties/compact-open-basis.md),
  [coherent](../properties/coherent.md), [Noetherian](../properties/noetherian.md) and
  [zero-dimensional](../properties/zero-dimensional.md).
- The five size, countability and completeness properties are [finite](../properties/finite.md),
  [countable](../properties/countable.md), [first countable](../properties/first-countable.md),
  [second countable](../properties/second-countable.md) and [Baire](../properties/baire.md).
- The four properties concerning quasi-metrics and games are
  [quasi-metrizable](../properties/quasi-metrizable.md),
  [completely quasi-metrizable](../properties/completely-quasi-metrizable.md),
  [convergently strongly Choquet](../properties/convergently-strongly-choquet.md)
  and [quasi-Polish](../properties/quasi-polish.md).

In a $T_0$ space the [specialisation preorder](../glossary/specialisation-preorder.md)
$x\le y\iff x\in\overline{\{y\}}$ is a partial order. This gives a
topological meaning to the order-theoretic properties in the list.

## Examples in ZFC

The examples include individual $T_0$ spaces and constructions using
[disjoint sums](../operators/sum.md),
[open extensions](../operators/open-extension.md),
[closed extensions](../operators/closed-extension.md),
[Alexandroff duplicates](../operators/alexandroff-duplicate.md),
[cofinite-point extensions](../operators/cofinite-point.md) and
[cofinite layers](../operators/cofinite-layer.md).

## Quasi-metrics and convergent play

In the strong Choquet game, a convergent strategy for the second player
forces the nested open sets to form a neighbourhood base at some point.
A compatible Smyth-complete quasi-metric
[gives a convergent strategy](../theorems/completely-quasi-metrizable-implies-convergently-strongly-choquet.md).
Conversely, on a quasi-metrizable space a convergent strategy
[gives a compatible Smyth-complete quasi-metric](../theorems/quasi-metrizable-convergently-strongly-choquet-implies-completely-quasi-metrizable.md).
Adding second countability gives precisely the quasi-Polish spaces.
In fact, on a [second countable $T_0$ space](../theorems/second-countable-t0-convergently-strongly-choquet-implies-quasi-polish.md),
a convergent strategy alone suffices.

Thus the last four properties admit just five combinations. The counts
include all choices of the first twenty-three properties.

| Quasi-metrizable | Completely quasi-metrizable | Convergent strategy | Quasi-Polish | Realised in ZFC | Independent |
| --- | --- | --- | --- | ---: | ---: |
| No | No | No | No | 885 | 4 |
| Yes | No | No | No | 756 | 0 |
| No | No | Yes | No | 174 | 0 |
| Yes | Yes | Yes | No | 56 | 0 |
| Yes | Yes | Yes | Yes | 98 | 0 |

For example, the [subsets of the real line ordered by end extension](../spaces/real-end-extension/index.md)
form a first-countable Scott dcpo with a compact open basis. This gives
a [convergent strategy](../theorems/first-countable-compact-open-basis-scott-d-space-implies-convergently-strongly-choquet.md),
although the space is [not quasi-metrizable](../spaces/real-end-extension/quasi-metrizable.md).
The [two ordinal chains with linked neighbourhoods](../spaces/two-ordinal-chains/index.md)
are first countable, Noetherian and Baire, yet have neither property.
At the other extreme, the [Smyth powerdomain of Baire space](../spaces/smyth-powerdomain-baire-space/index.md)
is a quasi-Polish coherent Scott dcpo that fails local compactness.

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

This example gives eight combinations. Take the [sum](../operators/sum.md) with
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

## Four independent combinations

The four independent combinations are exactly those of first-countable,
locally compact Scott dcpos without a convergent strong Choquet strategy.
All are sober, well-filtered, core-compact and Baire. They differ only
in compactness and coherence.

Under [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md),
every first-countable locally compact Scott dcpo
[admits a convergent strategy](../theorems/ma-aleph-one-first-countable-locally-compact-scott-d-space-implies-convergently-strongly-choquet.md).
The key [covering property](../theorems/ma-aleph-one-scott-countable-predecessors.md)
concerns a compact set $K$ in an open set $U$. Any $\aleph_1$ points of
$K$ lie in the union of countably many principal upper sets generated
by points of $U$. Using first countability and sobriety, the second player
can then choose a [countable family of neighbourhoods](../theorems/convergent-choquet-predecessor-covers.md)
for each marked neighbourhood and refine the play accordingly.

Conversely, suppose [a Luzin set exists](../axioms/exists-luzin-set.md),
as it [does under the continuum hypothesis](../theorems/ch-implies-exists-luzin-set.md).
The [space of tagged products](../spaces/luzin-tagged-products/index.md)
is a coherent, noncompact example. Its level at parameter zero is a
compact $G_\delta$ subspace with a pair of closed points for each of
uncountably many labels. Each open set separates at most countably
many of these pairs. A convergent
strategy would give a single countable family of open sets separating
all the pairs, a [contradiction](../spaces/luzin-tagged-products/convergently-strongly-choquet.md).

Taking the [disjoint sum](../operators/sum.md) with the
[rooted fork](../spaces/rooted-fork/index.md) makes the space
[incoherent](../theorems/sum-coherent.md). Adjoining a least point to
either example by the [open extension](../operators/open-extension.md)
makes it [compact](../theorems/open-extension-compact.md) and
[preserves and reflects coherence](../theorems/open-extension-coherent.md).
Neither the [sum](../theorems/sum-convergently-strongly-choquet.md) nor the
[extension](../theorems/open-extension-convergently-strongly-choquet.md)
can introduce a convergent strategy.
