---
name: 'The P-space threshold'
order: 1
status: lean
lean: TopologyByExample.Leptin.p_iff
---
## Statement

The [power](../index.md) $Y$ is a P-space exactly when $J$ is finite.

## Proof

*Finitely many rows imply the P-space property.* At a point of a
countable intersection of opens, choose one basic neighbourhood in
each. Test all rows on the union of the countably many column sets.
The resulting neighbourhood lies in the intersection.

*The P-space property forces finitely many rows.* If $J$ is infinite,
take the [convergent sequence](../values/sequence.md) of single cells
in distinct rows. With its limit this gives an infinite compact set.
In a Hausdorff P-space this is impossible, since each countable
subset is closed and discrete. $\blacksquare$
