---
value: false
status: lean
lean: TopologyByExample.LongLexicographicProduct.not_countableChainCondition
---
For each countable ordinal $\alpha$ let $U_\alpha$ be the open interval
$((\alpha,m),(\alpha+1,m))$ of $L$. It is nonempty, since $L$ is densely ordered, and every
point of $U_\alpha$ has first coordinate $\alpha$. So the sets $U_\alpha$ are uncountably many
pairwise disjoint nonempty open sets, and $L$ does not satisfy the countable chain condition.
The projection $L\times L^*\to L$ is a continuous surjection, and
[continuous images of spaces with the countable chain condition satisfy it](../../theorems/continuous-image-countable-chain-condition.md).
Hence $L\times L^*$ does not satisfy the countable chain condition. $\blacksquare$
