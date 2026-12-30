---
name: 'Escaping tails give a $k$-cover with no small $k$-subcover'
kind: general
concerns:
  properties: [compact, k-lindelof]
status: lean
lean: TopologyByExample.BranchHedgehog.large_k_cover
---
## Statement

Let an uncountable compact space $P$ index subsets $C_p$
of $X$ and sequences in $X$ satisfying the
[nearby sets criterion](escaping-tails-nearby-compact-sets.md).
If every $C_p$ is compact, there is a
[$k$-cover](../properties/k-lindelof.md) of $X$ such that
every $k$-subcover, a subfamily which is itself a $k$-cover, has
cardinality at least $|P|$.

## Proof

Take all open sets $U$ such that only finitely many indices
$p$ satisfy $C_p\subseteq U$. By the
[criterion](escaping-tails-nearby-compact-sets.md) every compact
set lies in one of them. The whole space is excluded.

Every $k$-subcover must account for all $|P|$ indices, since
each $C_p$ is compact. Each member accounts for only finitely
many, proving the bound. $\blacksquare$
