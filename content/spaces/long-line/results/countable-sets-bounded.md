---
name: Countable sets are bounded on both sides
status: lean
lean: TopologyByExample.LongLine.bddAbove_bddBelow_of_countable
order: 4
---
## Statement

Every countable subset of $\Lambda$ has an upper bound and a lower bound in $\Lambda$.

## Proof

Let $S \subseteq \Lambda$ be countable. The set $S \cap L$ is a countable subset of the long ray, so it
[has an upper bound $u \in L$](../../long-ray/results/countable-sets-bounded.md), and $u$ bounds $S$,
as the points $-p$ lie below $L$. The set $\{p \in M : -p \in S\}$ is a countable subset of the open
long ray, so it [has an upper bound $w \in M$](../../open-long-ray/results/countable-sets-bounded.md),
and $-w$ is a lower bound of $S$: it lies below every point of $L$, and $-w \le -p$ whenever
$p \le w$. $\blacksquare$
