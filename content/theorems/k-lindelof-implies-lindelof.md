---
name: A space that is k-Lindelöf is Lindelöf
kind: implication
hypotheses:
- k-lindelof
conclusion: lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.k2_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k2_1 _ _ h1 hn)
---
## Statement

If a space $X$ [is k-Lindelöf](../properties/k-lindelof.md), then $X$ [is Lindelöf](../properties/lindelof.md).

## Proof

Let $\mathcal U$ be an open cover of $X$. If it has a finite subcover
there is nothing to prove. Otherwise all finite unions of members of
$\mathcal U$ are proper open sets. They form a $k$-cover since each
compact set is covered by finitely many members of $\mathcal U$.

By the $k$-Lindelöf property, countably many of these unions form a
$k$-cover. They cover $X$ since each singleton is compact. Writing each
chosen union as a union of finitely many members of $\mathcal U$ gives
a countable subcover of $\mathcal U$. $\blacksquare$
