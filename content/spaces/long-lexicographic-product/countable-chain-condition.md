---
value: false
status: lean
lean: TopologyByExample.LongLexicographicProduct.not_countableChainCondition
---
## Proof

For each countable ordinal $\alpha$ let $U_\alpha$ be the open interval $((\alpha,m),(\alpha+1,m))$ of $L$. Every point of $U_\alpha$ has first coordinate $\alpha$, so the sets $U_\alpha$ are pairwise disjoint. Each is nonempty: with $x=(\tfrac12,0,0,\dots)$, which lies in $B$ and above $m$, the point $(\alpha,x)$ belongs to $U_\alpha$. Being nonempty and pairwise disjoint, the $U_\alpha$ are distinct for distinct $\alpha$, so there are uncountably many of them, and $L$ does not satisfy the countable chain condition.

The projection $L\times L^*\to L$ is a continuous surjection. If $L\times L^*$ satisfied the countable chain condition, then so would $L$, because
[continuous images of spaces with the countable chain condition satisfy it](../../theorems/continuous-image-countable-chain-condition.md). Hence $L\times L^*$ does not satisfy the countable chain condition. $\blacksquare$
