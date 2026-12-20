---
name: Countable partial colour assignments
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CompatibleColours.Space
  module: TopologyByExample.Spaces.CompatibleColours
forms:
  subject: the space of countable partial colour assignments
---
## Definition

Put $I=\mathcal P(\mathbb R)$ and let $C$ be the set of all
colourings $c:I\to\mathbb N$. Take points $x_i$ for $i\in I$.
Add isolated points $d_{M,p}$ for all countable sets $M\subseteq I$
and all partial functions $p:C\to\mathbb N$ with countable domain.
At $x_i$ use the neighbourhood base
$$
N(i,F)=\{x_i\}\cup\{d_{M,p}:i\in M,\ F\subseteq\operatorname{dom}p,\
   p(c)=c(i)\text{ for every }c\in F\},
$$
where $F$ ranges over finite subsets of $C$. Intersecting two
basic neighbourhoods at the same $x_i$ amounts to uniting their
finite sets of colourings. At distinct $x_i$ the intersections
consist entirely of isolated points.

## Description

The space is [$T_1$](t1.md) and [meta-Lindelöf](meta-lindelof.md).
For a countable open cover, recording just one extra colouring gives
a disjoint open refinement, so the space is
[countably paracompact](countably-paracompact.md).
On the other hand, there are enough indices to find infinitely
many with [compatible assignments](results/compatibility.md) in
any sequence of refinements of a suitable open cover.
Thus the space is [not submetacompact](submetacompact.md).
