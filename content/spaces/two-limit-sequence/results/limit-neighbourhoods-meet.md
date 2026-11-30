---
name: Neighbourhoods of the two limits meet
status: lean
lean: TopologyByExample.TwoLimitSequence.nonempty_inter
order: 2
---
## Statement

If $U$ is a neighbourhood of $a$ and $V$ is a neighbourhood of $b$, then
$U \cap V$ is nonempty.

## Proof

Since [the sequence converges to both limits](converges-to-both-limits.md), there
are $N$ and $M$ with $n \in U$ for $n \ge N$ and $n \in V$ for $n \ge M$. The
natural number $\max(N, M)$ lies in $U \cap V$. $\blacksquare$
