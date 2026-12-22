---
name: Marked Balogh space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MarkedBalogh.Space
  module: TopologyByExample.Spaces.MarkedBalogh
forms:
  subject: the marked Balogh space
---
## Definition

Put $I=\mathcal P(\mathbb N)$. Choose a transformation
$d:\mathcal P(I)\to\mathcal P(I)$ satisfying the
[diagonal condition of Balogh's Dowker space](../balogh-dowker/index.md).
Impose two more requirements.

* For every $i\in\mathbb N$, the set $C_i=\{a\in I:i\notin a\}$
  satisfies $d(C_i)=C_i$.
* There is a function $m:I\times I\to\mathbb N$ with $m(a,a)=1$
  for every $a$, with $\{l:m(a,l)>0\}$ countable for every $a$, such
  that for each label $l\in I$ the sets
  $R(l,j)=\{a:m(a,l)=j+1\}$ satisfy
  $d(R(l,j))=R(l,j+1)$ for every $j\in\mathbb N$.

Such a [marked transformation exists](results/transformation.md).
Use the layered topology on $I\times\mathbb N$. For each $a\in I$,
generate a filter $\mathcal F_a$ from all cofinite subsets of $I$ and
the sets
$$
\{b:b\in d(S)\iff a\in S\},\qquad S\subseteq I.
$$
The filter is allowed to contain the empty set. A set $U$ is open
exactly when $(a,n+1)\in U$ implies
$\{b:(b,n)\in U\}\in\mathcal F_a$ for every $a,n$.

## Description

This [completely normal](completely-normal.md)
[$T_1$](t1.md) space [fails countable metacompactness](countably-metacompact.md).
The fixed predicates give a [continuous projection to Cantor space](results/projection.md).
The marks separate heights locally, giving a
[$G_\delta$-diagonal](gdelta-diagonal.md).
The countable supports give [point-countable refinements](meta-lindelof.md),
and countability of the fibres gives
[hereditary realcompactness](hereditarily-realcompact.md).
