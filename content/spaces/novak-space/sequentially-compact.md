---
value: false
status: lean
lean: TopologyByExample.NovakSpace.not_seqCompactSpace
---
## Proof

Suppose $X$ were sequentially compact. Then $X \times X$ would also be sequentially compact: given a sequence $((x_n, y_n))$ in $X \times X$, pass first to a subsequence along which $(x_{n_k})$ converges, and then to a further subsequence along which $(y_{n_{k_j}})$ converges. Since [sequentially compact spaces are countably compact](../../theorems/sequentially-compact-implies-countably-compact.md), $X \times X$ would be countably compact, contradicting the result that [the square $X \times X$ is not countably compact](results/square.md). $\blacksquare$
