---
name: 'A convergent triangle for rows tending to zero'
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.System.triangle
order: 10
---
## Statement

Suppose each row of $a_{ij}=(x_{ij},y_{ij})$ tends to zero in $G$.
There is an infinite $M\subseteq\mathbb N$ such that every
neighbourhood of zero contains $a_{ij}$ for all but finitely many
pairs $i<j$ in $M$.

## Proof

For each row choose a [stage controlling its first projection](control.md).
[Record the array](record.md) at a stage $\alpha$ above all these
stages. Each row range in the first factor is still controlled,
and each visible row converges to zero by continuity of projection.

Requirement 1 of the [construction](construction.md) supplies $M$
with cofinite convergence to zero in the visible coordinates.
The first-coordinate triangle is prescribed at that stage. Apply
[extension of visible limits](lift.md) to the cofinite filter on
the selected pairs, with visible limit zero. $\blacksquare$
