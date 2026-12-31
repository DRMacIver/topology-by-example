---
name: Doubled bridges over rational columns
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RationalColumnBridges.Space
  module: TopologyByExample.Spaces.RationalColumnBridges
forms:
  subject: the space of doubled bridges over rational columns
---
## Definition

Start with a grid of isolated points $d(q,n)$ indexed by
$(q,n)\in\mathbb Q\times\mathbb N$. For each $q\in\mathbb Q$ add two
points $c(q,0),c(q,1)$. At each of these points take the same least
open neighbourhood, the *column*
$$
C_q=\{c(q,0),c(q,1)\}\cup\{d(q,n):n\in\mathbb N\}.
$$

For every ordered pair $s,t$ of rational sequences converging to the
same point of the usual real line, add two more points $b(s,t,0)$
and $b(s,t,1)$. The two sequences may coincide. At both of these
*bridge points* take the neighbourhood base
$$
B(s,t,k)=\{b(s,t,0),b(s,t,1)\}
\cup\{d(s_n,n),d(t_n,n):n\ge k\},\qquad k\in\mathbb N.
$$
These sets, the columns and the isolated singletons form a base.
Indeed, the listed sets containing a given nonisolated point are
nested, and every other point has its singleton in the base.

## Description

The [countable dense grid](separable.md) makes the space
[strongly star-Lindelöf](../../theorems/separable-implies-strongly-star-lindelof.md).
The pairs of added points ensure there is
[no closed point](has-closed-point.md), giving
[limit point compactness](../../theorems/not-has-closed-point-implies-limit-point-compact.md).
The space is [first countable](first-countable.md) and
[countably metacompact](countably-metacompact.md), with a
[compact open basis](compact-open-basis.md).

The bridges make the space [connected](connected.md), so the
[only clopen sets](../../theorems/connected-implies-countable-clopens.md)
are the empty set and the whole space. Nevertheless, the space
[maps continuously onto the real line](results/real-image.md) and
is [not pseudocompact](pseudocompact.md).
