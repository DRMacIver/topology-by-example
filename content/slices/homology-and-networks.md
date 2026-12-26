---
name: Homology and networks
properties:
- abelian-fundamental-group
- torsion-free-fundamental-group
- finite-fundamental-group
- finitely-generated-fundamental-group
- aspherical
- torsion-free-homology
- trivial-first-homology
- finitely-generated-homology
- open-components
- countable-pi-character
- countable-network
- countable-k-network
- countable-tightness
- countable-spread
- countable-extent
- countable-chain-condition
- countable-fan-tightness
- countable-pi-weight
- hereditarily-lindelof
- hereditarily-separable
order: 19
sparse:
  witnesses: certificates/homology-and-networks/witnesses.json
---
The first nine properties are
[abelian](../properties/abelian-fundamental-group.md),
[torsion-free](../properties/torsion-free-fundamental-group.md),
[finite](../properties/finite-fundamental-group.md) and
[finitely generated](../properties/finitely-generated-fundamental-group.md)
fundamental groups, [asphericity](../properties/aspherical.md),
[torsion-free homology](../properties/torsion-free-homology.md),
[trivial first homology](../properties/trivial-first-homology.md),
[finitely generated total homology](../properties/finitely-generated-homology.md)
and [open components](../properties/open-components.md). The last eleven are
[countable $\pi$-character](../properties/countable-pi-character.md),
a [countable network](../properties/countable-network.md),
a [countable $k$-network](../properties/countable-k-network.md),
[countable tightness](../properties/countable-tightness.md),
[countable spread](../properties/countable-spread.md),
[countable extent](../properties/countable-extent.md),
the [countable chain condition](../properties/countable-chain-condition.md),
[countable fan tightness](../properties/countable-fan-tightness.md),
[countable $\pi$-weight](../properties/countable-pi-weight.md) and being
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) or
[hereditarily separable](../properties/hereditarily-separable.md).

Homology detects the number of path components. The zeroth homology
group is free abelian on them, so
[finitely generated total homology](../properties/finitely-generated-homology.md)
forces the set of path components to be finite. There are then only
finitely many connected components. Each is closed, so each is also
[open](../theorems/finitely-generated-homology-implies-open-components.md).

The countability conditions make quite different demands. Consider the
[Boolean group of coordinate characters](../spaces/boolean-character-group/index.md).
It is countable and has
[countable fan tightness](../spaces/boolean-character-group/countable-fan-tightness.md).
Every [convergent sequence](../spaces/boolean-character-group/sequentially-discrete.md)
is eventually constant. Since the group is countable, it is hereditarily
Lindelöf. Thus [compact subsets are finite](../theorems/sequentially-discrete-hereditarily-lindelof-implies-anticompact.md).
The singletons give a [countable $k$-network](../theorems/anticompact-countable-network-implies-countable-k-network.md).
Yet the group has no countable local $\pi$-base at the identity.
Translating such a family to every point would make the group [first countable](../theorems/group-countable-pi-character-implies-first-countable.md),
which would force it to be discrete. It has
[no isolated points](../spaces/boolean-character-group/has-isolated-point.md).

Its [open extension](../operators/open-extension.md) is
[contractible](../theorems/open-extension-contractible.md). It retains
the [countable $k$-network](../theorems/open-extension-countable-k-network.md)
and [countable fan tightness](../theorems/open-extension-countable-fan-tightness.md),
and still fails [countable $\pi$-character](../theorems/open-extension-countable-pi-character.md).
This gives all nine of the first properties with only countable
$\pi$-character and [countable $\pi$-weight](../theorems/countable-pi-weight-implies-countable-pi-character.md)
missing among the last eleven.

In fact each of the 147 possible combinations of the first nine
properties occurs with each of the 64 combinations of the last eleven.
There are $147\cdot64=9{,}408$ possibilities in all. Each property
holds on a finite [disjoint sum](../operators/sum.md) exactly when it
holds on every summand. Thus one can arrange the algebra and the
components in one summand and the countability conditions in another,
keeping all the other properties true in each.
