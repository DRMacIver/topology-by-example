---
name: The incidence space of bounded colours
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RowColour.Bounded
  module: TopologyByExample.Spaces.RowColourSpaces
forms:
  subject: the incidence space of bounded colours
---
## Definition

Let $I=\{0,1\}^{\mathbb N}$ and $D=\mathbb N^I$. A *test* is a set
$t\subseteq I\times D$ for which the set
$$
L(t)=\{i:\exists c,\ (i,c)\in t\}
$$
is countable and, for every colouring $c\colon I\to\mathbb N$, the
set $V_c(t)=\{c(i):(i,c)\in t\}$ is finite.

Use the [row incidence construction](../../theorems/row-incidence-spaces.md).
Adjoin a foot $d_i$ for each $i\in I$. Basic neighbourhoods of a test
$t$ are the cones
$$
\uparrow F=\{s:s\text{ is a test and }F\subseteq s\},
\qquad F\subseteq t\text{ finite}.
$$
Basic neighbourhoods of $d_i$ are the sets
$$
B(i,A)=\{d_i\}\cup\uparrow(\{i\}\times A),
\qquad A\subseteq D\text{ finite}.
$$

## Description

This [coherent](coherent.md) [Scott space](scott.md) has a
[compact open basis](compact-open-basis.md). Tests can be combined
in pairs, making the space [hyperconnected](hyperconnected.md).
The finite bound on each column can prevent countably many
requirements from holding at once, so the space
[fails the Baire property](baire.md).

It is [weakly Lindelöf](weakly-lindelof.md),
[meta-Lindelöf](meta-lindelof.md) and
[countably metacompact](countably-metacompact.md), yet
[fails submetacompactness](submetacompact.md).
