---
name: Homogeneous layer of the Cantor pair extension
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OrderedCantorPairs.Space
  module: TopologyByExample.Spaces.OrderedCantorPairs
forms:
  subject: the homogeneous layer of the Cantor pair extension
---
## Definition

Let $K$ be the [ordered pair extension of Cantor space](../ordered-cantor-pairs/index.md),
$P$ its set of added points, and $d$ the old point with every bit zero.
With $I=\mathbb R\times\mathbb N$, take the subspace
$$
L=\{x\in K^I:\{i:x_i\ne d\}\text{ is countable and }
                   \{i:x_i\in P\}\text{ is infinite}\}.
$$
In particular each tuple has countably infinitely many entries in $P$.

## Description

Requiring infinitely many new entries yields a [homogeneous](homogeneous.md)
space, even though $K$ itself has two distinct orbits.
Countable supports let the neighbourhood player win the [W game](w-space.md).
On the other hand, there is enough room to prescribe arbitrary countably
many entries, which gives the [strong Choquet property](strongly-choquet.md).

The space is [$T_1$](t1.md) and [punctiform](punctiform.md).
All continuous maps to Hausdorff spaces are [constant](results/hausdorff-images.md).
Every neighbourhood contains a [copy of the factor](../../theorems/marked-layer-retract.md),
so the layer has no Hausdorff neighbourhoods. It satisfies the
[countable chain condition](countable-chain-condition.md) while containing
a [closed discrete set of size continuum](closed-discrete-continuum.md).
