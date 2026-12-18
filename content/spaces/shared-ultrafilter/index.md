---
name: Two ultrafilter limits with shared and private rows
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SharedUltrafilter.Space
  module: TopologyByExample.Spaces.SharedUltrafilter
forms:
  subject: the space of two ultrafilter limits with shared and private rows
---
## Definition

Fix a free ultrafilter $\mathcal U$ on $\mathbb N$. Take three disjoint
rows of isolated points $c_n,a_n,b_n$ indexed by $n\in\mathbb N$, and
adjoin two points $p,q$. For $A\in\mathcal U$ put
$$
P(A)=\{p\}\cup\{c_n,a_n:n\in A\},\qquad
Q(A)=\{q\}\cup\{c_n,b_n:n\in A\}.
$$
These sets form neighbourhood bases at $p$ and $q$ respectively.
Intersections at the same point correspond to intersections in the
ultrafilter, and $P(A)\cap Q(B)$ consists of isolated points.

## Description

The common row prevents [Hausdorff separation](t2.md) of $p$ and $q$.
The two private rows make the basic neighbourhoods
[regular open](semiregular.md). Yet no sequence of isolated points
can converge to either limit, and [every compact subset is finite](anticompact.md).
