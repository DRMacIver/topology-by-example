---
name: A countable power is simply connected iff the factor is
kind: transfer
operator: countable-power
rule: iff-all
property: simply-connected
status: lean
lean: TopologyByExample.CWComplexes.piNat_simplyConnected_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
is [simply connected](../properties/simply-connected.md) if and only if $X$ is.

## Proof

If $X$ is simply connected, the power is nonempty. Paths joining
two points and homotopies between such paths relative to their
endpoints can be chosen separately in each coordinate. Conversely,
the projection to coordinate zero is surjective, and it has the
diagonal as a section. Thus path connectedness descends, and a loop
in $X$ contracts by lifting it along the diagonal, contracting in the
power, and projecting back. $\blacksquare$
