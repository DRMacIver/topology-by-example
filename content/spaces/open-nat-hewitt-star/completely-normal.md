---
value: false
status: lean
lean: TopologyByExample.OpenNatHewittStar.not_completelyNormalSpace
---
## Proof

Suppose for a contradiction that $Y$ is completely normal. Because $\iota_1 : B \to Y$ is an embedding and [subspaces of completely normal spaces are completely normal](../../theorems/subspace-completely-normal.md), the space $B$ is completely normal, hence normal (since [completely normal spaces are normal](../../theorems/completely-normal-implies-normal.md)). Because $B$ is [T₁](../hewitt-star-doubled-circle/t1.md), it is R₀ (since [T₁ spaces are R₀](../../theorems/t1-implies-r0.md)), hence completely regular (since [normal R₀ spaces are completely regular](../../theorems/normal-r0-implies-completely-regular.md)) and therefore regular and T₀, which forces $B$ to be Hausdorff (since [T₀ regular spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [Urysohn spaces are Hausdorff](../../theorems/urysohn-implies-t2.md)), contradicting that $B$ is [not Hausdorff](../hewitt-star-doubled-circle/t2.md). $\blacksquare$
