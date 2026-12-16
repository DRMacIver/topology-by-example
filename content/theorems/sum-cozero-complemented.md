---
name: A disjoint sum is cozero complemented if and only if both summands are
kind: transfer
operator: sum
rule: iff-all
property: cozero-complemented
status: lean
lean: TopologyByExample.CozeroComplementedSpace.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) of two spaces is
[cozero complemented](../properties/cozero-complemented.md) if and only
if both spaces are cozero complemented.

## Proof

A set in the sum is a cozero set precisely when its intersections with
the summands are cozero sets there. Indeed, continuous real functions on
the summands combine into a continuous function on the sum and conversely.
Density too can be checked separately on each summand.

Thus cozero complements in the summands combine to give a cozero complement
in the sum. Conversely, given a cozero set in one summand, take the empty
set in the other and restrict a cozero complement in the sum back to the
first summand. $\blacksquare$
