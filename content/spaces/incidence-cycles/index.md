---
name: Incidence space of six sequences
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IncidenceCycles.Space
  module: TopologyByExample.Spaces.General.Bundle14
forms:
  subject: the incidence space of six sequences
---
## Definition

Take a tournament on the types $0,\ldots,5$, with the following
sets of outgoing neighbours.

$$
\begin{array}{c|cccccc}
i&0&1&2&3&4&5\\ \hline
R_i&\{4,5\}&\{0,5\}&\{0,1,4\}&\{0,1,2\}&\{1,3\}&\{2,3,4\}
\end{array}
$$

Replace each type $i$ by the sequence of vertices $(i,n)$ for
$n=0,1,\ldots$. Draw an edge from $(i,n)$ to $(j,m)$ when $j\in R_i$
and the following inequality holds.

$$
\begin{cases}
n+1\le m &\text{if }(i,j)=(0,5),\\
n\le m+1 &\text{if }(i,j)=(1,0),\\
n\le m &\text{otherwise.}
\end{cases}
$$

The points of the space are all vertices and all edges. Order each
vertex below every edge incident with it, with no other strict
comparisons. Take as closed sets the whole space and the finite lower
sets for this order. These include the empty set and are closed under
arbitrary intersections and finite unions.

## Description

This infinite [Noetherian](noetherian.md) space
[fails well-filteredness](well-filtered.md) and the
[$T_1$ axiom](t1.md). Its
[continuous self-maps with infinite image](results/infinite-image.md)
act by a common shift on the positive terms of all six sequences.
There are only [countably many continuous self-maps](countable-endomorphisms.md)
in all.
