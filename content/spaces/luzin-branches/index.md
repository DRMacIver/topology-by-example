---
name: A branching fence over a Ψ-space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LuzinBranches.Space
  module: TopologyByExample.Spaces.BranchingLuzinFences
forms:
  subject: the branching fence over a Ψ-space
---
## Definition

Let $X$ be the [Ψ-space of a Luzin family with separated initial segments](../luzin-traces/index.md).
Define the *branching fence* $V$ as follows. Take distinct points
$e_n$ for $n\in\mathbb N$, a point $t$, and vertices $v_{n,w}$
for $n\in\mathbb N$ and $w$ a finite word of real numbers, including
the empty word. The $e_n$ are isolated. The smallest neighbourhood
of $v_{n,w}$ is
$$
 P_{n,w}=\{e_n,e_{n+1}\}\cup
 \{v_{n,u}:u\text{ is a suffix of }w\}.
$$
Include $w$ itself among its suffixes. At $t$ use the base
$$
 T_m=\{t\}\cup\bigcup_{n\ge m,\,w}P_{n,w}.
$$
These sets and the isolated singletons form a base. Each contains
the smallest neighbourhood of every vertex in it by transitivity
of the suffix relation, and the tails decrease.

Adjoin a point $a$ to $X\times V$. A set is open if it has open
trace on the product and contains $a$ whenever it meets
$X\times\{e_0\}$. These two conditions are preserved by arbitrary
unions and finite intersections. The point $a$ is isolated.

## Description

In the [thick fence](../luzin-fence/index.md) each pair of successive
edges belongs to the smallest neighbourhoods of an uncountable
block of indistinguishable points. Here the vertices between the two
edges form a tree. Each vertex has uncountably many children, yet
vertices at any one depth are discrete. This makes the space
[σ-discrete](sigma-discrete.md) while still confining every countable
closed set to $X\times\{t\}$.

The space is [pseudonormal](pseudonormal.md) and
[of countable type](countable-type.md), but
[fails collectionwise Hausdorffness](collectionwise-hausdorff.md).
Its [isolated points are dense](dense-isolated-points.md) and
[every continuous real function is constant](strongly-connected.md).
