---
name: A space that is ultraparacompact is ultranormal
kind: implication
hypotheses:
- ultraparacompact
conclusion: ultranormal
status: lean
lean: TopologyByExample.ForbiddenTriples.f7_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f7_1 _ _ inferInstance hn)
---
## Statement

If a space $X$ [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is ultranormal](../properties/ultranormal.md).

## Proof

Given disjoint closed sets $A,B$, take a pairwise disjoint open cover
refining $\{X \setminus A, X \setminus B\}$. Each member meeting $A$
must lie in $X \setminus B$. The union of these members contains $A$
and misses $B$. It is clopen because its complement is the union of the
remaining members. $\blacksquare$
