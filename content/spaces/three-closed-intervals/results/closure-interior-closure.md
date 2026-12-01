---
name: The corresponding closure–complement subset is a finite interval sum
status: lean
lean: TopologyByExample.FiniteRealIntervalSums.closureInteriorClosureHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
---
## Statement

For the real subset $A$ giving [fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md),
the set $cicA$ is $[2,4]\cup[5,6]\cup[7,8]$ and is homeomorphic to $[0,1]\sqcup[0,1]\sqcup[0,1]$.
Here $c$ denotes closure and $i$ interior, applied from right to left.

## Proof

The three closed intervals are separated by gaps, so each is open and
closed in their union. Affine homeomorphisms from each interval to
$[0,1]$ combine to give the claimed homeomorphism. $\blacksquare$
