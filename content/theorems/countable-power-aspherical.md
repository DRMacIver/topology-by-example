---
name: A countable power is aspherical iff the factor is
kind: transfer
operator: countable-power
rule: iff-all
property: aspherical
status: lean
lean: TopologyByExample.CWComplexes.piNat_aspherical_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
is [aspherical](../properties/aspherical.md) if and only if $X$ is.

## Proof

A based map from a cube of dimension at least two into the power
is a sequence of based maps into $X$. If each is nullhomotopic relative
to the boundary, their nullhomotopies assemble into a nullhomotopy in
the power. Conversely, compose a based map into $X$ with the diagonal
and project a nullhomotopy in the power back onto its first coordinate. $\blacksquare$
