---
name: The interval-coloured Souslin tree
aliases: [The Souslin tree with marker tails and interval colours]
construction: base
requires: [binary-souslin-tree, ch]
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ProjectiveTree.Space required_pos_binary_2d_souslin_2d_tree required_pos_ch
  module: TopologyByExample.Spaces.ProjectiveTree.OrbitValues
forms:
  subject: the interval-coloured Souslin tree
---
## Definition

Assume a [normal binary Souslin tree](../../axioms/binary-souslin-tree.md)
$T$ exists and assume [CH](../../axioms/ch.md).
[Diamond](../../axioms/diamond.md) suffices for both by its
[tree](../../theorems/diamond-implies-binary-souslin-tree.md)
and [cardinal](../../theorems/diamond-implies-ch.md) consequences.

A point is a node $x$ of $T$, a binary sequence of length
$h(x)<\omega_1$. Choose maps
$$
m:\omega_1\longrightarrow T,\qquad c:\omega_1\longrightarrow[0,1]
$$
with every fibre unbounded. This is possible since
[$|T|=\aleph_1$](cardinality-aleph-one.md) and, by CH, the
interval has this size too. Partition $\omega_1$ into $\aleph_1$
sets of size $\aleph_1$ and give each a different label.

Extend the binary sequence of $x$ to a code $b_x\in 2^{\omega_1}$
by putting
$$
b_x(\xi)=
\begin{cases}
x(\xi)&\xi<h(x),\\
1&\xi\ge h(x),\ m(\xi)=x,\\
0&\text{otherwise}.
\end{cases}
$$
An ordinal $\xi\ge h(x)$ with $m(\xi)=x$ is a *marker* of $x$. The
*colour* of $x$ is $q(x)=c(h(x))$. Give the nodes the subspace
topology from $x\mapsto(b_x,q(x))$ into $2^{\omega_1}\times[0,1]$,
where $2$ is discrete.

## Description

Each point has its own markers arbitrarily far out in its code.
They make [every countable set closed](countable-sets-closed.md).
The *cone* at a node consists of the node and all its extensions.
Any finite part of a code can be [fixed throughout some higher
cone](results/finite-tests.md). Since antichains of $T$ are countable,
this gives [hereditary Lindelöfness](hereditarily-lindelof.md) and
[projective σ-compactness](projectively-sigma-compact.md).

The space is regular and Lindelöf, hence
[paracompact](../../theorems/regular-lindelof-implies-paracompact.md)
and therefore [shrinking](../../theorems/normal-paracompact-implies-shrinking.md).
Clopen sets [separate its points](totally-separated.md), yet they
[do not form a base](zero-dimensional.md). Moreover the fibres of $q$
over $0$ and $1$ are [disjoint zero sets with no clopen
separator](results/endpoint-fibres.md).
The covering dimension is [exactly one](results/dimension.md), and every
homeomorphism of the space [preserves the union of these two
fibres](results/endpoint-invariance.md).
