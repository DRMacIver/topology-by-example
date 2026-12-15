---
name: A space that is second countable is k-Lindelöf
kind: implication
hypotheses:
- second-countable
conclusion: k-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.k4_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k4_1 _ _ inferInstance hn)
---
## Statement

If a space $X$ [is second countable](../properties/second-countable.md), then $X$ [is k-Lindelöf](../properties/k-lindelof.md).

## Proof

Fix a countable base $\mathcal B$ for $X$ and a $k$-cover $\mathcal U$.
There are only countably many finite unions of members of $\mathcal B$.
For each such union $V$ contained in a member of $\mathcal U$, choose
one member $U_V$ containing $V$.

Given a compact set $K$, take $U\in\mathcal U$ containing $K$. The basic
open sets contained in $U$ cover $K$, so finitely many suffice. Their
union $V$ satisfies $K\subseteq V\subseteq U$, and hence $K\subseteq U_V$.
Thus the chosen sets form a countable $k$-cover. $\blacksquare$
