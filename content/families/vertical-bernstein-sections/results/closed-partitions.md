---
name: 'Countable closed partitions'
order: 6
status: lean
lean: TopologyByExample.VerticalBernstein.section_sigma
---
## Statement

The section $Y_S$ is $\sigma$-connected if and only if $S$ is
$\sigma$-connected.

## Proof

*From the base to the section.* Each part of a countable closed partition
of the section is a union of whole fibres by
[$\sigma$-connectedness of the fibres](balls.md). Its image is closed
since the complement is the [open image](projection.md) of its complement.
Thus the partition descends to one of $S$ with just as many parts.

*From the section to the base.* Pull any countable closed partition of
$S$ back along the continuous surjection. $\blacksquare$
