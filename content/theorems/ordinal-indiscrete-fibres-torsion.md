---
name: Periodic homeomorphisms of an ordinal with indiscrete fibres
kind: general
concerns: {properties: [artinian, torsion-homeomorphism-group]}
status: lean
lean: TopologyByExample.OrdinalFibres.torsion_iff
---
## Statement

An [ordinal with nonempty indiscrete fibres](ordinal-indiscrete-fibres.md)
$F_\xi$ has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
if and only if there is a natural number $n$ with $|F_\xi|\le n$ for all
$\xi$.

## Proof

The [homeomorphism group](ordinal-indiscrete-fibres-homeomorphisms.md)
is the product of the symmetric groups on the fibres. Suppose every
element of this group has finite order. Each fibre is finite, since
on an infinite set one can [shift a copy of the integers](discrete-torsion-homeo-implies-finite.md)
and fix all other points. Choose a full cycle on each finite fibre and
take the homeomorphism given by these cycles. Its order is divisible
by every cycle length, so it bounds all the fibre sizes.

Conversely, if all fibre sizes are at most $n$, the order of each
symmetric group divides $n!$. Every element of the product raised to
the power $n!$ is therefore the identity. $\blacksquare$
