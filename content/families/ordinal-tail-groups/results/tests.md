---
name: 'Patterns and countable translates'
order: 4
status: lean
lean: TopologyByExample.OrdinalTail.countable_images
---
## Statement

Every countable test has at most countably many patterns.
In particular $G$ is [$\omega$-narrow](../../../theorems/real-factorization-narrow.md).

## Proof

On any subset $K$ of the coordinates a tail has either empty
trace or a trace determined by its first member. If $K$ is
countable, the traces of tails form a countable family and
so do their finite sums.

Each neighbourhood of zero contains $[0,K]$ for a countable
$K$. Its translates by representatives of the patterns on
$K$ cover $G$. $\blacksquare$
