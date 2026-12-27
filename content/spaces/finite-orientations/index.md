---
name: Space of finite orientations
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LargeOrientation.Space
  module: TopologyByExample.Spaces.LargeOrientation
forms:
  subject: the space of finite orientations
---
## Definition

Let $A=\mathcal P(\mathcal P(\mathbb N))$. The vertices of $X$ are finite
terms. There is a plain vertex $p_a$ for every $a\in A$, and for any
vertices $u,v,t$ there is a vertex $[u,v,t]$.

Each vertex has a finite list of arrows. A plain vertex has the empty
list. The list for $[u,v,t]$ starts with $u\to v$ and continues with
the list for $t$. First assemble the whole list, without testing any
intermediate list. If it contains a loop or both directions of one
edge, discard the entire list. Call the remaining arrows the **extra
arrows** of the vertex.

The **record** of $x$ consists of its extra arrows together with every
arrow $x\to y$ for $y\ne x$. It never contains a reversed pair, since
the extra arrows run between proper subterms. For a finite set $s$ of
arrows let $B_s$ consist of the vertices whose records include $s$.
The sets $B_s$ are a base, with $B_\varnothing=X$ and
$B_s\cap B_t=B_{s\cup t}$.

A prescription $s$ with no loops or reversed pairs is realised by
writing its edges as a list ending in a plain vertex. For such $s$,
$x\in\overline{B_s}$ precisely when the record of $x$ contains no
reverse of an arrow in $s$. Indeed, this is exactly when $s$ can be
combined with every finite prescription in the record of $x$.

## Description

The space is [Hausdorff](t2.md) and [almost hereditarily Lindelöf](almost-hereditarily-lindelof.md).
It follows that [each point is a Gδ](../../theorems/almost-hereditarily-lindelof-t2-imply-gdelta-points.md).
Even the closures of continuum many open neighbourhoods of a point
[fail to isolate it](countable-closed-pseudocharacter.md). The same
finite prescriptions give [superconnectedness](superconnected.md),
while the number of extra arrows yields a
[cover by countably many closed discrete sets](sigma-closed-discrete.md).
