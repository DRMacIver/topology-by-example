---
name: Arens–Fort extension of the tagged pairs
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SplitRows.Extension.nonempty}
lean:
  type: TopologyByExample.SplitRows.Extension
  module: TopologyByExample.Spaces.SplitExtension
forms:
  subject: the Arens–Fort extension of the tagged pairs
---
## Definition

Let $T\subseteq Z=\mathbb N^{\omega_1}\times\{0,1\}$ be the
[tagged oscillating pairs](../tagged-oscillating-pairs/index.md).
Apply the [Arens–Fort extension construction](../arens-fort-oscillating-pairs/index.md)
to $T$ in this ambient product. In detail, let $A$ be the
[Arens–Fort space](../arens-fort-space/index.md) with distinguished
point $p$. Fix a dense sequence $(d_k)$ in $Z$, which exists by
[separability of the first factor](../arens-fort-oscillating-pairs/results/dense-sequence.md)
and finiteness of the second. Number the columns of $A$ using a pairing
function $\langle\cdot,\cdot\rangle:\mathbb N^2\to\mathbb N$.
The space is the following subspace of $Z\times A$.
$$
X=(T\times\{p\})\cup\{(d_k,(\langle k,j\rangle,n)):
       k,j,n\in\mathbb N,\ (\langle k,j\rangle,n)\ne p\}.
$$

## Description

The space is [hereditarily Lindelöf](hereditarily-lindelof.md),
with [countably many isolated points forming a dense set](results/remainder.md).
The closed copy of the tagged pairs ensures that
[its square is not Lindelöf](lindelof-square.md).

Taking the [product with the Boolean group of coordinate characters](../crowded-split-rows/index.md)
preserves this obstruction and removes every isolated point.
