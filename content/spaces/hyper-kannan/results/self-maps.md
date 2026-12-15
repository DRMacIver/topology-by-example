---
name: Self-maps after coarsening the topology
status: lean
lean: TopologyByExample.HyperKannan.rigid
order: 1
---
## Statement

Every continuous self-map of the [hyperconnected space](../index.md)
is constant or the identity.

## Proof

No function $g:D\to D\times D$ sends a node ultrafilter $u_x$ to a
filter finer than $G$. If it did, the coordinate projections of the
image ultrafilter would refine $u_0$ and $u_1$ and thus equal them.
At least one of these belongs to a node different from $x$, contrary
to the [choice of ultrafilters](../../kannan-rajagopalan-hart/index.md).
Nor can a sequence tend to $G$, in the sense of eventually lying in
every member of $G$. Composing such a sequence with the row coordinate
$D\to\mathbb N$, which tends to infinity along $u_0$, would give a
forbidden function $g$.

Let $f$ be continuous for the coarser topology. For any original open
set $V$ and $S\in G$, the set
$$
V_S=V\cup\bigcup_{p\in S}L_p
$$
is open in the coarser topology, since every odd tree was originally
open. Thus $f^{-1}(V_S)$ is open in the original topology. We show
that $f^{-1}(V)$ meets the three original openness conditions.

* At a node $x$ mapping into $V$, suppose that $u_x$-many children
  map outside $V$. Assign to each child the index of the odd tree
  containing its image, arbitrarily if none does. For each $S\in G$,
  $u_x$-many children map into $V_S$ and outside $V$, so their assigned
  indices belong to $S$. This gives a forbidden function $g$.
* At a nonroot of an even tree mapping into $V$, a failure of the
  condition at an assigned row gives infinitely many distinct branches
  with a point in the corresponding cone mapping outside $V$. Choose
  a sequence of such points, one from each of distinct branches.
  For each $S\in G$ the images eventually belong to $V_S$. Thus their
  odd tree indices, again completed arbitrarily, tend to $G$.
* At either end mapping into $V$, failure of the tail condition gives
  a sequence of points in trees tending to that end with images
  outside $V$. Once more those images eventually lie in $V_S$ for
  every $S\in G$, giving the same contradiction.

Thus $f$ is continuous in the original topology. The
[original classification](../../kannan-rajagopalan-hart/countable-endomorphisms.md)
applies. $\blacksquare$
