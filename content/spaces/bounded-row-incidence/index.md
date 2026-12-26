---
name: The bounded row incidence space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RowIncidence.Bounded.Space false
  module: TopologyByExample.Spaces.RowIncidenceBounded
forms:
  subject: the bounded row incidence space
---
## Definition

Let $I=\{0,1\}^{\mathbb N}$. For $t\subseteq I\times\mathbb N$ write
$$
H_n(t)=\{i\in I:(i,k)\in t\text{ for some }k\ge n\}.
$$
A *test* is a set $t\subseteq I\times\mathbb N$ for which $H_n(t)$
is finite for some $n$. Thus outside finitely many rows the column
indices of $t$ are bounded.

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

Every test uses only finitely many rows in sufficiently high columns.
This gives [submetacompactness](submetacompact.md). In low columns
a single test may use uncountably many rows, obstructing
[point-countable refinements](meta-lindelof.md). The
[variant with countable support](../countable-support-row-incidence/index.md)
is [meta-Lindelöf](../countable-support-row-incidence/meta-lindelof.md).
