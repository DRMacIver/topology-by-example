---
name: A locally compact Dowker space from a Souslin tree
aliases: []
construction: base
requires: [binary-souslin-tree]
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SouslinDowker.Space required_pos_binary_2d_souslin_2d_tree
  module: TopologyByExample.Spaces.SouslinDowker
forms:
  subject: the Dowker space from a Souslin tree
references:
- {source: rudin-1955-dowker, locator: "§§2–3", note: "The tree construction is refined here by taking finite unions of earlier compact clopen neighbourhoods."}
---
## Definition

Fix a [normal binary Souslin tree](../../axioms/binary-souslin-tree.md) $T$.
For a point $p=(x,n)$ of $X=T\times\mathbb N$, call the length of the node
$x$ its *height* and $n$ its *rank*. The *strict cone* $C_s$ at a node $s$
consists of the pairs whose nodes properly extend $s$. A point is *earlier*
than $p$ if it has smaller height, or the same height and smaller rank.

Choose [blocks](results/blocks.md) $B(p,i)$ for each $p\in X$ and $i\in\mathbb N$.
Write
$$
 U(p,m)=\{p\}\cup\bigcup_{i\ge m} B(p,i).
$$
The choices satisfy the following conditions.

* Each block is a finite union of sets $U(q,k)$ with $q$ earlier than $p$.
  Its points are earlier than $p$ and have rank at most the rank of $p$.
* For each earlier $q$, some $U(p,m)$ misses $U(q,0)$. For each strict cone
  containing $p$, some $U(p,m)$ lies in that cone.
* At a nonzero limit height $\alpha$, every $U(p,m)$ contains
  $(x\!\upharpoonright\!\beta,n)$ for all sufficiently large $\beta<\alpha$.
  If $n>0$, it also contains a point of height $\alpha$ and rank $n-1$.
* At height zero and at successor heights take all blocks empty.

A set is open if it contains some $U(p,m)$ about each of its points $p$.
These sets $U(p,m)$ form a [local base](results/basis.md) of [clopen sets](results/clopen.md).

## Description

The space has [cardinality $\aleph_1$](results/cardinality.md) and is
[first countable](first-countable.md), [Hausdorff](t2.md),
[locally countable](locally-countable.md) and
[locally compact](weakly-locally-compact.md). It is
[collectionwise normal](collectionwise-normal.md), yet the
[closed rank tails](countably-metacompact.md) prevent even countable
metacompactness. This makes it a
[Dowker space](../../theorems/normal-hausdorff-not-countably-paracompact-implies-dowker.md),
since [collectionwise normality implies normality](../../theorems/collectionwise-normal-implies-normal.md)
and [countable paracompactness implies countable metacompactness](../../theorems/countably-paracompact-implies-countably-metacompact.md).
Both the [square](results/square.md) and the
[product with the unit interval](results/interval-product.md) fail to be normal.

Every subspace is [realcompact](hereditarily-realcompact.md). The space is
[scattered](scattered.md), but [no countable family of discrete subspaces
covers it](results/no-discrete-cover.md).
