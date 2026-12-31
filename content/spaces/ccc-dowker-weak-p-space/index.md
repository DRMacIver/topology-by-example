---
name: A ccc Dowker weak P-space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.Independence.CccDowker.Space
  module: TopologyByExample.Spaces.CccDowkerValues
forms:
  subject: the ccc Dowker weak P-space
---
## Definition

Take the [Carvalho–Rodrigues Dowker P-space](../carvalho-rodrigues-dowker-p-space/index.md)
as $Y$ and form its [ultranormal ccc enlargement](../../theorems/ultranormal-ccc-enlargement.md).

Thus the new carrier is $Y$ together with rows $(b,s,T,L)$, where
$b\in Y$, $s$ is a finite subset of $Y$, $T$ is a finite family of
finite subsets of $Y$, and $L$ is a finite set of natural numbers.
Use the binary columns of the enlargement, with a maximal family as
in that construction. Each finite list of the chosen columns generates
a partition into clopen cells. These cells form a base.

## Description

The [closed copy](results/closed-core.md) of the original Dowker space
still prevents [countable metacompactness](countably-metacompact.md),
and hence [subparacompactness](../../theorems/subparacompact-implies-submetacompact.md).
The enlarged space is [ultranormal](ultranormal.md) and has
[countable sets closed](countable-sets-closed.md), so is a normal
Hausdorff weak P-space. It satisfies the
[countable chain condition](countable-chain-condition.md), even though
[every nonempty open set contains an uncountable closed discrete subset](countable-extent.md).

Both the [size and density](results/sizes.md) are $\aleph_2$.
The numerical tags $L$ make the space
[meagre in itself](second-category.md).
