---
name: "Cantor double with convergent branches"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CantorBranchDouble.Space"
  module: TopologyByExample.Spaces.CantorBranchDouble
forms:
  subject: the Cantor double with convergent branches
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the [Cantor set](../cantor-set/index.md).
Call its elements *branches*. For $b\in C$ let $b|n$ be its initial
word of length $n$, and write $[b|n]=\{c\in C:c|n=b|n\}$.

Take a lower point $\ell_b$ and an upper point $u_b$ for each
$b\in C$. Add all finite binary words, including the empty word,
and a separate sequence of distinct points $s_k$ for $k\in\mathbb N$.
All four sets of points are disjoint.

The words and the $s_k$ are isolated. At $u_b$ take the sets
$$
  H(b,n)=\{u_b\}\cup\{b|k:k\ge n\}
$$
as a neighbourhood base. At $\ell_b$ first form
$$
  V(b,n)=\{s_k:k\ge n\}\cup
  \bigcup_{c\in[b|n]}(\{\ell_c\}\cup H(c,n)).
$$
Use the sets $L(b,n)=V(b,n)\setminus H(b,0)$ as a neighbourhood
base there. A set is open if at each of its upper and lower points
it contains one of the corresponding sets. This condition passes to
unions and finite intersections since the sets at each point decrease
with $n$. The [prescribed neighbourhoods are open](first-countable.md).

## Description

The words $b|k$ converge to $u_b$ and together with this limit form
a [clopen set](results/clopen-branches.md). This gives
[uncountably many clopen sets](countably-many-clopen-sets.md).
Meanwhile the sequence $(s_k)$
[converges to every lower point](unique-sequential-limits.md).
The space is [$T_1$](t1.md), and the two kinds of isolated points
form a [countable dense set](separable.md).

Every open set containing all the lower points has a
[countable compact complement](results/complements.md).
This gives [compactness](compact.md) of the space and forces every
continuous real function to have [countable range](functionally-countable.md).
Consequently the space is
[projectively γ](../../theorems/functionally-countable-implies-projectively-gamma.md)
and hence [projectively Rothberger](../../theorems/projectively-gamma-implies-projectively-rothberger.md).
