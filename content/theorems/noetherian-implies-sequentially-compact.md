---
name: Noetherian spaces are sequentially compact
kind: implication
hypotheses: [noetherian]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.NoetherianValues.sequentiallyCompact
---
## Statement

Every [Noetherian](../properties/noetherian.md) space is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Let $(x_n)$ be a sequence. By the descending chain condition, there is a minimal closed set $C$ for which $I=\{n:x_n\in C\}$ is infinite. Fix $x\in C$. For every open neighbourhood $U$ of $x$, the proper closed subset $C\setminus U$ contains $x_n$ for only finitely many indices. Thus the subsequence indexed by $I$ in increasing order converges to $x$. $\blacksquare$
