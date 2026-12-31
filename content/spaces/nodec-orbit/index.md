---
name: Homogeneous nodec refinement of a Luzin subgroup
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.NodecOrbit.Space required_pos_ch
  module: TopologyByExample.Spaces.NodecOrbit
forms:
  subject: the homogeneous nodec refinement of a Luzin subgroup
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). On
[Baire space](../baire-space/index.md) $P=\mathbb N^{\mathbb N}$
write $\oplus$ for coordinatewise bitwise exclusive or and $T$
for the left shift, $Tx(n)=x(n+1)$.

Choose a [Luzin subgroup](../../theorems/luzin-boolean-pair-subgroup.md)
$S\subseteq P$ containing all eventually zero sequences. Thus $S$
is uncountable and meets every meagre subset of $P$ countably.
Use the construction there to ensure that the
[pair code](../../theorems/boolean-pair-code.md) $C$ maps $S^2$
onto $P$ and that $Tx\in S$ for uncountably many $x\in S$.

Fix a free ultrafilter $r$ on $\mathbb N$ and choose an
[ultrafilter](../../theorems/branch-shell-ultrafilters.md) $p$ on
$P$ at $0$ with the following properties.

* Every residual set belongs to $p$.
* For $A\in r$ the sequences whose first nonzero entry occurs at
  an index in $A$ form a member of $p$.
* For each dense open $D$ there is an open $V\in p$ with
  $\overline V\subseteq D\cup\{0\}$.

For $x\in S$ translate $p$ to $p_x=x\oplus p$. Give $S$ the
topology with basic sets
$$
U^*=\{x\in S:U\in p_x\},\qquad U\subseteq P\text{ open}.
$$
These cover $S$ and $(U\cap V)^*=U^*\cap V^*$. Write $X$ for the
resulting space, a [translated refinement](../../theorems/translated-nodec-traces.md)
of $S$.

## Description

The translations make $X$ [homogeneous](homogeneous.md) and can
also be [localized](strongly-locally-homogeneous.md) to clopen sets.
Yet [no group structure](admits-topological-group-structure.md) makes
it a topological group. It is [nodec](nodec.md),
[extremally disconnected](extremally-disconnected.md) and
[Pytkeev](pytkeev.md), with [countable π-weight](countable-pi-weight.md)
but [no σ-locally finite network](sigma-locally-finite-network.md).

Every subspace is [Rothberger](results/hereditary.md), while each
[projectively Hurewicz subspace](results/small.md) is countable.
The space is [hereditarily Lindelöf](hereditarily-lindelof.md)
and [hereditarily separable](hereditarily-separable.md).
Since it is also [zero-dimensional](zero-dimensional.md) and
[Hausdorff](submetrizable.md), it is
[perfectly normal](../../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md)
and [strongly paracompact](../../theorems/regular-lindelof-implies-strongly-paracompact.md).
By Rothberger selection it is a
[van Douwen D-space](../../theorems/t1-menger-implies-van-douwen-d-space.md).

Every nonempty open part of the square
[maps onto Baire space](results/surjection.md) and
[is neither normal nor countably paracompact](results/square.md).
In particular the square fails to be [Lindelöf](lindelof-square.md).
Compare the [clopen refinement of a Luzin set](../boolean-luzin/index.md),
where all finite powers are hereditarily Rothberger.
