---
name: The incidence space of matching colours
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RowColour.Matching
  module: TopologyByExample.Spaces.RowColourSpaces
forms:
  subject: the incidence space of matching colours
---
## Definition

Give $I=\{0,1\}^{\mathbb N}$ its lexicographic order with $0<1$ and
fix a well-order $\prec$ on $I$. Put $D=\mathbb N^I$. A *test* is a
set $t\subseteq I\times D$ satisfying the following conditions.

* On the set of labels $L(t)=\{i:\exists c,\ (i,c)\in t\}$, the order
  $\prec$ agrees with the lexicographic order or its reverse.
* If $(i,c),(j,c)\in t$, then $c(i)=c(j)$.

Use the [row incidence construction](../../theorems/row-incidence-spaces.md).
In addition to the tests there is a foot $d_i$ for each $i\in I$.
At a test $t$ use the cones
$$
\uparrow F=\{s:s\text{ is a test and }F\subseteq s\},
\qquad F\subseteq t\text{ finite},
$$
as a neighbourhood basis. At $d_i$ use
$$
B(i,A)=\{d_i\}\cup\uparrow(\{i\}\times A),
\qquad A\subseteq D\text{ finite}.
$$

## Description

This [sober](sober.md) [coherent](coherent.md)
[Scott space](scott.md) has a
[compact open basis](compact-open-basis.md). It is
[weakly Lindelöf](weakly-lindelof.md) and
[meta-Lindelöf](meta-lindelof.md).

A [countable open cover](countably-metacompact.md) can be refined by
a point-finite open cover because a single colouring records which
members cover the feet. For an open cover with no member containing
two distinct feet, every [sequence of open refinements](submetacompact.md)
leaves a test in infinitely many members at every stage.
