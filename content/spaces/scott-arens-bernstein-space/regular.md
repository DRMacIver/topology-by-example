---
value: false
status: lean
lean: TopologyByExample.ScottArensBernsteinSpace.not_regularSpace
---
## Proof

Suppose $B(X)$ were regular. Because $v : X \to B(X)$ is an embedding and
[regularity passes to subspaces](../../theorems/subspace-regular.md),
[Scott’s modified Arens square](../scott-arens-square/index.md) would be regular. Since $X$ is
[Urysohn](../scott-arens-square/urysohn.md) (hence Hausdorff) and
[second countable](../scott-arens-square/second-countable.md), $X$ would be metrizable (by the
theorem that
[regular Hausdorff second countable spaces are metrizable](../../theorems/regular-t2-second-countable-implies-metrizable.md)),
hence completely regular and functionally Hausdorff (since
[completely regular T₀ spaces are functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md)),
contradicting that
[Scott’s modified Arens square is not functionally Hausdorff](../scott-arens-square/functionally-hausdorff.md).
Thus $B(X)$ is not regular. $\blacksquare$
