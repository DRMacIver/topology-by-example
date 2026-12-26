---
name: The bounded row incidence space with countable support
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RowIncidence.Bounded.Space true
  module: TopologyByExample.Spaces.RowIncidenceBounded
forms:
  subject: the bounded row incidence space with countable support
---
## Definition

Let $I=\{0,1\}^{\mathbb N}$. For $t\subseteq I\times\mathbb N$ write
$$
H_n(t)=\{i\in I:(i,k)\in t\text{ for some }k\ge n\}.
$$
A *test* is a set $t\subseteq I\times\mathbb N$ for which $H_0(t)$
is countable and $H_n(t)$ is finite for some $n$. Thus $t$ meets
only countably many rows, and outside finitely many rows its column
indices are bounded.

The points are the tests together with a distinct foot $d_i$ for each
$i\in I$. Write $\uparrow F$ for the set of tests containing $F$.
Take all $\uparrow F$ for finite $F\subseteq I\times\mathbb N$, together
with all
$$
B(i,A)=\{d_i\}\cup\uparrow(\{i\}\times A)
\qquad(i\in I,\ A\subseteq\mathbb N\text{ finite}),
$$
as a basis. This is the [row incidence construction](../../theorems/row-incidence-spaces.md),
since the tests are closed under subsets and include the empty set
and every row $R_i=\{i\}\times\mathbb N$.

## Description

Requiring a single entry in each row gives
[point-countable refinements](meta-lindelof.md). Even a countably
infinite set of rows suffices to [obstruct point-finite refinements](metacompact.md).
The bound on columns still gives [submetacompactness](submetacompact.md).
Dropping the support restriction destroys the
[meta-Lindelöf property](../bounded-row-incidence/meta-lindelof.md).
