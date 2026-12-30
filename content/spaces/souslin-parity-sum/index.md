---
name: The Souslin parity sum
aliases: [The sum of three parity projections of a free Souslin tree]
construction: base
requires: [diamond]
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ProjectiveParity.Space required_pos_diamond
  module: TopologyByExample.Spaces.ProjectiveParity.Values
forms:
  subject: the Souslin parity sum
---
## Definition

Assume [diamond](../../axioms/diamond.md). Take an
[integer tree reflecting pairs](../../theorems/diamond-reflection-for-pairs-of-tree-nodes.md).
Its nodes are integer sequences of countable ordinal length,
with countably many nodes at each height, every integer allowed
as a next letter and extensions to all higher levels. A name
$u=(\alpha,n)$ denotes the $n$th node listed at level $\alpha$,
allowing repetitions.

Use three maps $e_0,e_1,e_2$ from $\mathbb Z$ to $2=\{0,1\}$.
Their joint values are

$$
\begin{array}{c|ccc}
k & e_0(k)&e_1(k)&e_2(k)\\ \hline
1 & 1&0&1\\
2 & 0&1&1\\
3 & 1&1&0\\
\text{otherwise} & 0&0&0
\end{array}
$$

Applying $e_i$ letter by letter gives a
[binary Souslin tree reflecting pairs](../../theorems/diamond-binary-tree-reflecting-pairs.md)
$T_i$. Write $p_i(u)$ for the resulting node of $T_i$.

Choose a map $\xi\mapsto(m_0(\xi),m_1(\xi),m_2(\xi))$
from $\omega_1$ to triples of names such that every triple
recurs unboundedly often. There are only $\aleph_1$ triples,
so a partition of $\omega_1$ into $\aleph_1$ sets of size
$\aleph_1$ suffices.

For $i=0,1,2$, give the nodes of $T_i$ the
[marker topology](../../theorems/souslin-colours-realization.md)
with one colour. In detail, a node $x$ of height $\alpha$
gets a code $b_x\in 2^{\omega_1}$ by retaining its original
letters below $\alpha$ and setting
$$
b_x(\xi)=1\quad\Longleftrightarrow\quad x=p_i(m_i(\xi))
\qquad(\xi\ge\alpha).
$$
The codes carry the subspace topology of the product of
discrete two-point spaces. Call the resulting space $X_i$.

The **Souslin parity sum** is the topological sum
$X=X_0\sqcup X_1\sqcup X_2$.

## Description

Every pair of bits can be prescribed independently in any
two columns of the table. This makes
[each mixed pair hereditarily Lindelöf](results/mixed-products.md).
Together with the reflection property it gives a
[Lindelöf square for every subspace](results/subspace-squares.md).

The three bits always have even parity. The joint markers
eventually violate this relation for any three given points,
while points projected from a common high node obey it for
arbitrarily long initial segments. This yields a
[non-Lindelöf cube](results/cube.md).

All countable sets are [closed](countable-sets-closed.md).
Even [every crowded subspace is rigid](results/rigid-subspaces.md).
