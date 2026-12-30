---
name: Square with a duplicated Cantor set
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BoundaryGerms.Square
  module: TopologyByExample.Spaces.BoundaryGerms.SquareProfile
forms:
  subject: the square with a duplicated Cantor set
---
## Definition

Let $M=[0,1]^2$ and put the middle-thirds Cantor set $C$ on the
lower edge. Identify $C$ with $\{0,1\}^{\mathbb N}$ by the usual
homeomorphism and give it the finer topology of the
[Cantor set with countable compact patches](../cantor-germ-remainder/index.md)
and call this space $P$. Its inclusion $i:P\to M$ is a continuous
injection.

Use [duplication in compact open patches](../../theorems/compact-open-patch-duplication.md).
The space $X$ consists of an ordinary copy $o[M]$ and an extra
copy $e[P]$. For each compact open subset $K$ of $P$, take a
chart $s_K:M\to X$ using $e(p)$ at the points $i(p)$ with
$p\in K$, and $o(m)$ at every other point $m$. Declare a set
open when its inverse image under each chart is open.

## Description

Every chart is an open copy of the closed square. The ordinary
copy is [compact and dense](results/dense-square.md). The extra
points form a closed copy of $P$. Collapsing the two copies
over each point of $C$ gives a local homeomorphism $\pi:X\to M$
and the [Hausdorff reflection](results/reflection.md).

The space is [contractible](contractible.md) and locally a
[two-dimensional half-space](locally-n-euclidean-half-space.md).
It is [countably metacompact](countably-metacompact.md) and
has [countable extent](countable-extent.md), but the extra
points contain a discrete subspace of cardinality continuum.
Thus it [fails countable spread](countable-spread.md) and
[cannot be hereditarily separable](../../theorems/hereditarily-separable-implies-countable-spread.md),
although it is [separable](separable.md).

Although the charts are two-dimensional, the space is
[not finite-dimensional](finite-dimensional.md). It is still
[countable-dimensional](countable-dimensional.md).
It is also [cozero complemented](cozero-complemented.md), since the
ordinary square is a dense retract.

Pushing the whole square upward gives the contraction.
Sending it into one vertical segment and exchanging two copies
of its lower endpoint gives a
[fixed-point-free self-map](fixed-point-property.md).
