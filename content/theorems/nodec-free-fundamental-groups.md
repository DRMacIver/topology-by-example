---
name: Free fundamental groups of nodec spaces
kind: general
concerns:
  properties: [nodec, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.NodecSpace.free_fundamentalGroup
---
## Statement

Each fundamental group of a [nodec](../properties/nodec.md) space is free.

## Proof

Write $O$ for the union of all hyperconnected open subsets of $X$
and set $U_i=O\cup\{i\}$ for $i\in X$. First we show that every
loop in $U_i$ contracts in $X$ through loops fixing its basepoint.

If the loop visits a point $i\notin O$, use that point as basepoint.
It is [closed](nodec-compact-hyperconnected.md), so the
[loop contraction](nodec-hyperconnected-loops.md) applies.
Changing the basepoint back along part of the loop preserves
triviality of its class.

For a loop entirely in $O$ the same contraction applies if the
basepoint $a$ is closed. Otherwise $\overline{\{a\}}$ has nonempty
interior $V$ containing $a$, since the singleton is not nowhere
dense. As in the [loop contraction](nodec-hyperconnected-loops.md),
$O\cap\overline V$ is clopen in $O$. Thus the entire loop lies in
$\overline V\subseteq\overline{\{a\}}$, where $a$ is a
[generic point](has-generic-point-implies-contractible.md).
Sending the loop instantly to $a$ gives the contraction.

It follows by reversing one path and concatenating that any two
paths with the same endpoints in $U_i$ are homotopic in $X$ relative
to endpoints. Give $X$ the finer topology in which a set is open
if its trace on every compact subset is relatively open.
Each $U_i$ is now open, because each compact set contains
[only finitely many points outside $O$](nodec-compact-hyperconnected.md)
and these points are closed.

Paths and path homotopies are unchanged, since the interval and
square are compact and every continuous map from them therefore
has compact image. The sets $U_i$ now form an open cover in which
$U_i\cap U_j=O$ whenever $i\ne j$. Apply the
[common overlap criterion](common-overlap-free-fundamental-groups.md).
$\blacksquare$
