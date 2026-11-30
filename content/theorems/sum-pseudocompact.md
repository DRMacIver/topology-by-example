---
name: A disjoint sum is pseudocompact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: pseudocompact
status: lean
lean: TopologyByExample.pseudocompactSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [pseudocompact](../properties/pseudocompact.md) if and only if $X$ and $Y$ are both pseudocompact.

## Proof

*If $X$ and $Y$ are pseudocompact.* Let $f$ be a continuous real function on $X \sqcup Y$. Its restrictions to $X$ and to $Y$ are continuous, so they are bounded, and hence $f$ is bounded.

*If $X \sqcup Y$ is pseudocompact.* Let $f$ be a continuous real function on $X$. Extend it by $0$ on $Y$; since $X$ and $Y$ are open in $X \sqcup Y$, the extension is continuous, so it is bounded, and hence $f$ is bounded. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
