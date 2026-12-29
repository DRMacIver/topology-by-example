---
value: true
status: lean
lean: TopologyByExample.HeightLeaves.countableType
---
The quotient $Y$ is [locally compact](locally-compact.md) and
[Hausdorff](t0.md), hence [Čech complete](../../theorems/weakly-locally-compact-t2-implies-cech-complete.md)
and [of countable type](../../theorems/cech-complete-implies-countable-type.md).

Project the enlarged space onto $Y$ by sending each leaf to its
parent. This map is continuous with finite fibres. It is closed,
since a closed set containing a leaf also contains its parent, so
its image is its trace on $Y$. Apply the
[proper preimage theorem](../../theorems/countable-type-proper-preimages.md).
$\blacksquare$
