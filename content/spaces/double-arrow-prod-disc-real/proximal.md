---
value: false
status: lean
lean: TopologyByExample.DoubleArrowProdDiscReal.not_proximalSpace
---
The map $p \mapsto (p, 0)$ embeds the [double arrow space](../double-arrow/index.md) $D$ as the closed slice $D \times \{0\}$ in $X$. If $X$ were proximal, restrict a witnessing uniformity and each
entourage chosen by the [winning strategy](../../properties/proximal.md)
to the slice. Every play there gives a legal play in $X$. A convergent
sequence of replies has its limit in the closed slice, and an empty
intersection remains empty on restriction. Hence $D$ would be proximal.
Since $D$ is [separable](../double-arrow/separable.md) and [proximal separable spaces are second countable](../../theorems/proximal-separable-implies-second-countable.md), this would contradict that $D$ is [not second countable](../double-arrow/second-countable.md). $\blacksquare$
