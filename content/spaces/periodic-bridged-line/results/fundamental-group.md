---
name: Free fundamental group of rank $\aleph_0$
status: lean
lean: TopologyByExample.LineBridges.Rows.countable_calculation
---
## Statement

At every basepoint the fundamental group is free of countably
infinite rank. The first integral homology group is free abelian
of countably infinite rank. All higher homotopy groups vanish,
as do all higher singular homology groups with coefficients in
any commutative ring.

## Proof

The original real line is contractible and locally path
connected. Each row has infinitely many bridges and there
are only countably many rows. The
[group calculation for rows of bridges](../../../theorems/line-bridges-fundamental-group.md)
therefore gives both ranks and the vanishing assertions.
$\blacksquare$
