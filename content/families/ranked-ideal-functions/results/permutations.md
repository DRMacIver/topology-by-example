---
name: 'Freely permutable functions'
order: 10
status: lean
lean: TopologyByExample.IdealPoint.System.actions
---
## Statement

There is an infinite set of functions on which every permutation is
induced by a homeomorphism of the function space.

## Proof

Take an infinite small set of labels, or the full set if all small
sets are finite. Any permutation supported there preserves the ideal
in both directions. Extend it to the domain by fixing $p$ and act
on functions by precomposition with the inverse. A function taking
a fixed nonzero value on just one of these labels and zero elsewhere
moves with that label. $\blacksquare$
