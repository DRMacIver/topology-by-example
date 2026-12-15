---
name: A space that has all countable subsets closed is sequentially discrete
kind: implication
hypotheses:
- countable-sets-closed
conclusion: sequentially-discrete
status: lean
lean: TopologyByExample.ForbiddenTriples.r6_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r6_1 _ _ inferInstance hn)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md), then $X$ [is sequentially discrete](../properties/sequentially-discrete.md).

## Proof

Let $x_n\to x$. The countable set $\{x_n:n\in\mathbb N\}\setminus\{x\}$
is closed. Its complement is an open neighbourhood of $x$ containing
all sufficiently late terms, so those terms equal $x$. $\blacksquare$
