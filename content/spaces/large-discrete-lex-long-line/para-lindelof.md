---
value: false
status: lean
lean: TopologyByExample.LargeDiscreteLexLongLine.not_paraLindelof
---
Since $Y$ is nonempty, fix $y_0 \in Y$. The embedding $\iota(t) = (y_0, t)$ identifies $L$ homeomorphically with the slice $\{y_0\} \times L$, which retracts from $Y \times L$ via the second projection. Pulling back any open cover of $L$ along the second projection, taking a locally countable open refinement in $X$, and restricting back along $\iota$ shows that if $X$ were para-Lindelöf then $L$ would be para-Lindelöf, hence [meta-Lindelöf](../../theorems/para-lindelof-implies-meta-lindelof.md). Since $L$ is [sequentially compact](../long-line/sequentially-compact.md) (and therefore countably compact), this would force $L$ to be [compact](../../theorems/countably-compact-meta-lindelof-implies-compact.md), contradicting that $L$ is [not compact](../long-line/compact.md). $\blacksquare$