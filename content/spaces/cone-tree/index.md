---
name: Cone tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ConeTree.Space
  module: TopologyByExample.Spaces.ConeTree
forms:
  subject: the cone tree
---
## Definition

The points are the finite words over $\{0,1\}\times\mathbb N$, with the
empty word as root. For a word $x$, let $x(b,i)$ denote its child obtained
by appending $(b,i)$. Write $C(x)$ for the **cone** consisting of $x$ and
all its descendants. Each word heads two **blocks**
$$
B(x,b)=\{x\}\cup\{x(b,i):i\in\mathbb N\},\qquad b\in\{0,1\}.
$$

A set $U$ is open if, whenever $U$ meets $B(x,b)$, it contains the
whole cone $C(x(b,i))$ for all but finitely many $i$. This holds for
the empty set and the whole tree. The condition passes to arbitrary
unions, and finite intersections preserve it because a finite union
of finite exceptional sets is finite.

## Description

Each block carries the cofinite topology. The blocks overlap along
the tree, giving [connectedness](connected.md), and the two blocks
at each word allow [regular open neighbourhoods](semiregular.md)
to exclude its parent. The full cones make the tree
[paracompact](paracompact.md), but the grandchildren of the root
supply a [failure of coherence](coherent.md).
