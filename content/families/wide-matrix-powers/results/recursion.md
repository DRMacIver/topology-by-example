---
name: Choosing the rows for finite products
order: 3
status: lean
lean: TopologyByExample.PowerRows.exists_prepared
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md) there is a
matrix satisfying the [two row conditions and simultaneous decisions](../index.md).

## Proof

There are at most $\mathfrak c$ cones since each is specified by a
countable ordinal and one subset of it. There are therefore at most
$\mathfrak c$ finite conditions and at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ countable families of finite
tuples of conditions. List the realizable conditions in order type
$\omega_1$ and likewise the countable families, including the ordinary
families of single conditions.

At stage $i$ require the new row to realize the condition at position
$i$. It must also decide the ordinary families listed before $i$. For
each earlier family of tuples, fix any of the previously chosen rows
in any set of slots and retain the tuples they realize there. Include
among the families to be decided every projection of the retained
family to a single slot. These choices involve just finitely many slots
and countably many earlier rows. There are still only countably many
decisions to make.

Starting with the prescribed condition, visit these families in
sequence. Add a compatible member whenever one exists. Otherwise the
current condition already witnesses incompatibility with the whole
family. The increasing sequence of realizable conditions has a common
realization, since any two conflicting requirements would already
conflict at a finite stage. Take such a row as $u_i$.
$\blacksquare$
