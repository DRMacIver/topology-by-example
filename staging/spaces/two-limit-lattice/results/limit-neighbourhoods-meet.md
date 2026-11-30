---
name: Neighbourhoods of the two limits meet
status: lean
lean: TopologyByExample.TwoLimitLattice.nonempty_inter
order: 1
---
## Statement

Every neighbourhood of $c$ meets every neighbourhood of $r$.

## Proof

Let $U$ be a neighbourhood of $c$ and $V$ one of $r$. Since
[the diagonal converges to both limits](diagonal-converges-to-both-limits.md), there are $M$ and
$N$ with $(n, n) \in U$ for every $n \ge M$ and $(n, n) \in V$ for every $n \ge N$. Taking $n$ the
larger of $M$ and $N$ gives a point $(n, n)$ of $U \cap V$. $\blacksquare$
