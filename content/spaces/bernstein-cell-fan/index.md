---
name: Fan of Bernstein cells
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BernsteinCellFan.Space
  module: TopologyByExample.Spaces.BernsteinCellFanProfile
forms:
  subject: the fan of Bernstein cells
---
## Definition

**The tags.** Put $D=[0,1]$. Choose $\tau\colon D\to D$ so that every
nonempty perfect set in $D$ contains infinitely many points of each tag
$d\in D$. To see that this is possible, enumerate the triples $(P,d,n)$
of such a perfect set, a tag and a natural number in order type the initial
ordinal of the continuum. There are at most continuum many closed sets by
second countability. Each $P$ has cardinality the continuum, so at its turn
we can give a previously unused point of $P$ the tag $d$. Tag any points
left over arbitrarily.

**One cell.** Take a point $t$, leaves $a_d$ for $d\in D$ and markers
$b_y$ for $y\in D$, all distinct. A set $U$ is open if it satisfies three
conditions.

1. If $t\in U$, the tags $\tau(y)$ of the markers $b_y$ outside $U$ form
   a finite set.
2. If $a_d\in U$, then $U$ contains all but finitely many markers of tag $d$.
3. If $b_y\in U$, then $U$ contains the leaves $a_z$ for all $z$ in some
   punctured neighbourhood of $y$ in $D$.

Each condition is preserved by arbitrary unions and finite intersections.

**The fan.** At level $n=0,1,\ldots$ take disjoint copies $Z_{n,i}$ of
this cell, for $0\le i\le n$. Add a point $p$ outside the cells. Set
$$
G=\prod_{n\ge 0}\{0,\ldots,n\}
$$
and fix an injection $e\colon G\to D$, possible since $G\subseteq\mathbb N^\mathbb N$.
The *column* $C_g$ of $g\in G$ consists of $p$ and the leaf $a_{e(g)}$ in
$Z_{n,g(n)}$ for each $n$. A set is open if its trace on every cell is
open and, whenever it contains $p$, it contains all but finitely many
points of each column. Thus the cells are clopen and the columns are
convergent sequences together with their limit.

## Description

The second player [wins the $k$-Menger game](strategically-k-menger.md)
on this fan, yet [one selection per cover can fail](k-rothberger.md)
even when the whole sequence of covers is known. For finite subsets
[one selection suffices](omega-rothberger.md).

The fan is [sequential](sequential.md), yet [in a single cell no
sequence of leaves approaches the point $t$](frechet-urysohn.md).
The cells are [compact](sigma-compact.md) and [hyperconnected](t2.md).
Together with the convergence of the columns, this makes every
[continuous real function bounded](pseudocompact.md). The fan is also
[strongly Choquet](strongly-choquet.md).

All [compact subsets of the fan are closed](kc-space.md). In the
[square](kc-square.md), the diagonal of a single cell is a compact
set that fails to be closed.
