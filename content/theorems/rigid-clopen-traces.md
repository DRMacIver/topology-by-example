---
name: 'One choice of ultrafilters makes the clopen trace refinement of every dense subset of Baire space rigid'
kind: general
concerns:
  properties: [rigid, countable-pi-weight, extremally-disconnected, nodec]
status: lean
lean: TopologyByExample.RigidTraces.simultaneous_rigidity
---
## Statement

There is a single assignment $x\mapsto p_x$ of ultrafilters on
$P=\mathbb N^{\mathbb N}$ as in the
[shell construction](branch-shell-ultrafilters.md) with the following
property. On every $S\subseteq P$ dense in the usual topology take the
[clopen trace topology](clopen-traces-open-sets.md) with basis
$$
U^*_S=\{x\in S:U\in p_x\},\qquad U\subseteq P\text{ open}.
$$
For any two such sets $S,T$, every homeomorphism between open
subspaces of the respective refinements fixes each branch in its
domain. In particular every refinement is [rigid](../properties/rigid.md).

## Proof

For each $x$ and each free ultrafilter $r$ on the natural numbers,
fix a candidate $q(x,r)$ given by the shell construction. Well order
$P$. At stage $y$, choose $p_y=q(y,r)$ so that no earlier $p_x$ and
no countable record satisfy the two
[compatibility conditions](branch-rigidity-codes.md) from $p_x$ to
$p_y$. Each pair consisting of an earlier point and a record excludes
at most one $r$. There are at most $\mathfrak c$ such pairs, whereas
there are $2^{\mathfrak c}$ ultrafilters on the natural numbers and
only countably many of them are principal.

Consider a homeomorphism $h$ from one open piece to another and
$x$ in its domain. Record $(a_j,h(a_j))$ on a countable dense
sequence of the domain. Such a sequence exists because traces of
ordinary cylinders form a countable π-base. Indeed each nonempty
ordinary open $U$ contains a cylinder and its trace contains
$U\cap S$, as $p_z$ converges to $z$.

We verify compatibility from $p_x$ to $p_{h(x)}$.

1. For every open $U\in p_x$, the domain meets $U$ in a nonempty
   relatively open set. A basic neighbourhood of $x$ in the domain
   has the form $W^*_S$ with $W\in p_x$ open, and $U\cap W$ is a
   nonempty open set, so it meets $S$. Its image under $h$ is a nonempty
   open piece in the refined target. Every such piece contains
   $V\cap T$ for a nonempty ordinary open $V$, so is somewhere dense
   in $P$. The recorded images of terms in $U$ are dense in that
   image because the refinement contains the ordinary topology.
2. For every open $V\in p_{h(x)}$, the inverse image of its trace
   contains a basic neighbourhood $U^*_S$ of $x$ inside the domain.
   All the terms $a_j\in U$ therefore have images in $V^*_T$, which
   lies inside the ordinary closure of $V$.

Using the inverse homeomorphism gives compatibility in the opposite
direction. If the points differed, one of the two directions would
have been excluded when the later point was reached. $\blacksquare$
