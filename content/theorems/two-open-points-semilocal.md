---
name: Failure of semilocal contractibility after adjoining two isolated points
kind: transfer
operator: two-open-points
clauses:
  - [~arg1.totally-separated, arg1.discrete, ~result.semilocally-contractible]
status: lean
lean: TopologyByExample.TwoOpenPoints.not_semiContractible
lean_proof: >-
  fun ht hs => Classical.byContradiction fun h =>
    @TopologyByExample.TwoOpenPoints.not_semiContractible X _ ht h hs
---
## Statement

If $X$ is [totally separated](../properties/totally-separated.md)
and nondiscrete then the [extension by two isolated points](../operators/two-open-points.md)
is not [semilocally contractible](../properties/semilocally-contractible.md).

## Proof

Take a nonisolated point of $X$. At this point no neighbourhood
in the extension [has nullhomotopic inclusion](two-open-points-inclusion.md).
$\blacksquare$
