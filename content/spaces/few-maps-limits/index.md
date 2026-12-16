---
name: Two limits of hyperconnected blocks
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FewMapsLimits.Space
  module: TopologyByExample.Spaces.General.Bundle24
forms:
  subject: the space of two limits of hyperconnected blocks
---
## Definition

Take disjoint copies $B_i$ of $\mathbb N$ for $i\ge0$ and one further
point $q$. Write $p$ for point $0$ in $B_0$. Choose the
[simultaneously separated ultrafilters](../../theorems/simultaneous-ultrafilter-separation.md)
on a countably infinite alphabet $D$, indexing them by pairs $(i,x)$
of a block and a point in it. Fix a bijection
$c:\mathbb N\times D\to\mathbb N$ and call $c(x,d)$ a child of $x$,
with letter $d$.

Say a set $U$ is *large at* $x$ in block $B_i$ if
$$
\{d:c(x,d)\in U\cap B_i\}\in u_{i,x}.
$$
Here and below the coordinates $x,c(x,d)$ are read in the indicated
block. Declare $U$ open under the following conditions.

1. Within each block $U$ is large at every included point. If $U$
   meets the block it is also large at all but finitely many of its
   points.
2. If $p\in U$, then in every sufficiently late block $U$ is large
   at $0$.
3. If $q\in U$, then in every sufficiently late block $U$ is large
   at $1$.

Largeness at a point is preserved under finite intersection and
passage to supersets. Thus the conditions are stable under finite
intersections and arbitrary unions. Each block has exactly the
relative topology in the first condition, since a relatively open
set there extends to an open set by including everything outside
that block. The blocks $B_i$ for $i>0$ are clopen.

## Description

The [hyperconnected blocks](results/blocks.md) have only constant
continuous maps between distinct blocks. The whole space is
[$T_1$](t1.md) and has
[countably many continuous self-maps](countable-endomorphisms.md).
Its two distinguished points lie in
[different components but the same quasicomponent](connected-quasicomponents.md).
The positive blocks also witness the failures of the
[F-space property](f-space.md) and
[cozero complementation](cozero-complemented.md).
