---
property: weakly-locally-compact
value: true
status: lean
lean: TopologyByExample.OrdinalSpace.weaklyLocallyCompactSpace
---
Let $s < \alpha$. The set $[0, s]$ is open, as shown in the definition. It is also
compact. The order of the space is a well order, so every nonempty subset has a
greatest lower bound and every nonempty subset with an upper bound has a least upper
bound, by the theorem that
[every bounded subset of a well-ordered set has a least upper bound](../../../theorems/well-order-conditionally-complete.md).
So the closed interval $[0, s]$ is compact, by the theorem that
[closed intervals of a conditionally complete linear order are compact](../../../theorems/conditionally-complete-order-compact-intervals.md).
Hence $[0, s]$ is a compact neighbourhood of $s$. $\blacksquare$
