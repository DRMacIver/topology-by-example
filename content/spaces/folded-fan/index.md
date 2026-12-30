---
name: Folded fan
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FoldedFan.Space
  module: TopologyByExample.Spaces.FoldedFanGeometry
forms:
  subject: the folded fan
---
## Definition

Take $C=\{0,1\}^{\mathbb N}$ with the product topology, numbering
coordinates from zero. In $C\times[0,4]$ collapse $C\times\{0\}$ to a
single point $o$. Make one further identification on each spoke
$\{c\}\times[0,4]$ for which $c$ is eventually constant.

Let $n$ be the least index from which $c$ is constant, and put
$r=1/(2(n+1))$. Put $a=1$ if the tail is zero and $a=3$ if it is one.
Identify the heights $a-t$ and $a+t$ for $0\le t\le r$. Give the
resulting space $F$ the quotient topology. Write $q$ for the quotient
map and $L_i=q(C\times\{i\})$ for $i=1,3$.

## Description

The folded fan is a [dendroid](results/dendroid.md). The two layers
$L_1$ and $L_3$ are [disjoint](results/disjoint.md) and
[closed](results/closed.md). A compact connected set can come
arbitrarily close to every point of the fan while
[missing either prescribed layer](results/shore.md). Yet no such
set can [miss both layers](results/union.md) once it comes close
enough to both the vertex and the tops of the spokes.

The fan [contracts to its vertex](results/pointed-contraction.md).
Every [connected neighbourhood contains the vertex](results/connected-neighbourhoods.md),
and every [nonempty subcontinuum has the fixed-point property](results/hereditary-fixed-points.md).
