---
value: false
status: lean
lean: TopologyByExample.LiphamUniformPort.UniformPortCorkscrew.not_separableSpace
---
## Proof

The metrizable space $Y$ is [not Lindelöf](../uniform-metric-bridge-tree/lindelof.md), so it is not separable, because [separable metrizable spaces are second countable](../../theorems/separable-metrizable-implies-second-countable.md) and [second countable spaces are Lindelöf](../../theorems/second-countable-implies-lindelof.md). The projection $\pi$ maps $X$ continuously onto $Y$, and [continuous images of separable spaces are separable](../../theorems/continuous-image-separable.md). Hence $X$ is not separable. $\blacksquare$
