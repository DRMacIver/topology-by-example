---
name: A hyperconnected Q-space without a countable discrete cover
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TraceQSpace.Point
  module: TopologyByExample.Spaces.TraceQTests
forms:
  subject: the hyperconnected Q-space without a countable discrete cover
---
## Definition

Put $X=\mathcal P(\mathcal P(\mathbb N))$ and
$\kappa=2^{\mathfrak c}=|X|$. Use two kinds of columns, one for each
subset $A\subseteq X$ and one for each point $j\in X$. Fix a table of
natural numbers with rows $x\in X$ and entries $g(x,A)$ and $h(x,j)$
in the respective columns. Require that every prescription of values
in countably many columns is realized by more than $\mathfrak c$ rows.

To construct such a table, index the columns by distinct subsets of
$X$. Consider pairs $(D,T)$ where $D\subseteq X$ is countable and
$T$ is a function from a countable family of subsets of $D$ to
$\mathbb N$. There are at most $\kappa$ such pairs since
$\kappa^{\aleph_0}=\kappa$. Assign to each pair $\kappa$ distinct
rows, using disjoint groups of rows for different pairs. At a row
assigned to $(D,T)$ put $T(B\cap D)$ in the column indexed by $B$
whenever this value is defined. Put zero in all remaining entries.

Given countably many columns, choose one point of the symmetric
difference of each pair of distinct indexing sets. The resulting
countable set $D$ distinguishes the columns by their traces.
Thus we can prescribe $T$ on these traces to obtain the desired values.

For $A\subseteq X$, $n\in\mathbb N$ and $j\in X$ put
$$
C(A,n)=\{x\in A:g(x,A)\le n\},\qquad
B_j=\{j\}\cup\{x:h(x,j)>0\}.
$$
Take as a base the sets obtained by intersecting finitely many
$B_j$, deleting finitely many sets $C(A,n)$ and removing a countable
set. An empty intersection means all of $X$.

## Description

[Every subset is a $G_\delta$](every-subset-gdelta.md), so this is
also a [$\Delta$-space](../../theorems/every-subset-gdelta-implies-delta-set-space.md).
It is [hyperconnected](hyperconnected.md) and
[all countable sets are closed](countable-sets-closed.md).
Yet its [diagonal is not a $G_\delta$](gdelta-diagonal.md), and
[it is not submetacompact](submetacompact.md).
[No countable discrete cover exists](sigma-discrete.md). Even
[covering by countably many Hausdorff subspaces](countable-dimensional.md)
is impossible.
