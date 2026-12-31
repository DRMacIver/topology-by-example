---
name: Homogeneous layer of the ordered pair extension of Cantor space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OrderedCantorPairs.Space
  module: TopologyByExample.Spaces.OrderedCantorPairs
forms:
  subject: the homogeneous layer of the ordered pair extension of Cantor space
---
## Definition

Let $K$ be the [ordered pair extension of Cantor space](../ordered-cantor-pairs/index.md),
$P$ its set of added points, and $d$ the old point with every bit zero.
With $I=\mathbb R\times\mathbb N$, take the subspace
$$
L=\{x\in K^I:\{i:x_i\ne d\}\text{ is countable and }
                   \{i:x_i\in P\}\text{ is infinite}\}.
$$
This is the [marked layer](../../theorems/marked-layer-homogeneous.md) of $K^I$
for $P$ and $d$. Since $d\notin P$, each tuple in $L$ has countably infinitely
many entries in $P$. We call the points of $P$ *new*.

## Description

Requiring infinitely many new entries yields a [homogeneous](homogeneous.md)
space, even though $K$ itself has [two orbits](../ordered-cantor-pairs/results/orbits.md).
Countable supports let the neighbourhood player win the [W game](w-space.md).
On the other hand, there is enough room to prescribe arbitrary countably
many entries, which gives the [strong Choquet property](strongly-choquet.md).

The space is [$T_1$](t1.md) and [punctiform](punctiform.md).
All continuous maps to Hausdorff spaces are [constant](results/hausdorff-images.md).
Every neighbourhood contains a [copy of the factor](../../theorems/marked-layer-retract.md),
so no neighbourhood is Hausdorff and the layer is
[nowhere locally compact](nowhere-locally-compact.md). It satisfies the
[countable chain condition](countable-chain-condition.md) while containing
a [closed discrete set of size continuum](closed-discrete-continuum.md).
