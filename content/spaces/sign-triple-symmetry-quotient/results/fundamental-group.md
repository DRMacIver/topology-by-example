---
name: The fundamental group is dihedral of order eight
status: lean
lean: TopologyByExample.SignSymmetries.fundamentalGroup
order: 2
---
## Statement

At every basepoint of the [dihedral quotient](../index.md) the
fundamental group is isomorphic to $(C_2\times C_2)\rtimes C_2$,
with the last factor acting by interchange. This is the dihedral group
of order eight.

## Proof

The total space of the [covering](covering.md) is a product of three
[simply connected spaces](../../nonzero-sign-triples/simply-connected.md).
Fix a lift $p$ of the basepoint. A loop lifts from $p$ to $g p$ for
a unique group element $g$. This element depends only on the homotopy
class by homotopy lifting. Concatenation corresponds to multiplication,
up to the order convention for paths, which can be reversed by
inversion. Every element occurs since a path joining $p$ to $g p$
projects to a loop. A loop lifting to a loop at $p$ is null-homotopic
since a based contraction upstairs projects to one downstairs.

In the semidirect product, the two factors of $C_2\times C_2$ act
by the first two reversals and the last $C_2$ acts by interchange with
a reversal. This group also acts as the eight symmetries of a square
by changing signs and interchanging the coordinates of its vertices
$(\pm1,\pm1)$. $\blacksquare$
