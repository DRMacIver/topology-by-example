---
name: 'First countability and the index set'
order: 5
status: lean
lean: TopologyByExample.RayPowers.first_iff
---
## Statement

The power $X$ is [first countable](../../../properties/first-countable.md)
if and only if $I$ is countable.

## Proof

*Countably many coordinates.* Use the [local base](cylinders.md)
indexed by the finite subsets of $I$.

*First countability forces countability.* First countability implies
the [Fréchet–Urysohn property](../../../theorems/first-countable-implies-frechet-urysohn.md),
then [sequentiality](../../../theorems/frechet-urysohn-implies-sequential.md)
and hence [countable tightness](../../../theorems/sequential-implies-countable-tightness.md).
Apply the [tightness criterion](tight.md). $\blacksquare$
