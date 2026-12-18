---
name: Infinitely many characters of order two
status: lean
lean: TopologyByExample.FiniteCircleEarring.infinite_characters
order: 1
---
## Statement

The fundamental group of the [shrinking bouquet](../index.md)
at the common point $o$ admits infinitely many distinct homomorphisms
to $\mathbb Z/2\mathbb Z$.

## Proof

Each branch is a four-point circle. Its fundamental group
[maps onto the group of order two](../../../theorems/two-level-group-quotient.md).
We can take $o$ as basepoint since the circle is path connected.
Compose such a homomorphism with the map induced by the
[retraction onto that branch](../semilocally-simply-connected.md).
A loop in the branch mapping to the nonidentity element becomes
constant under every other branch retraction. The resulting
homomorphisms are therefore pairwise distinct. $\blacksquare$
