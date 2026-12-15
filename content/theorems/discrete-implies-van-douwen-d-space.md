---
name: A space that is discrete is a D-space in the sense of van Douwen
kind: implication
hypotheses:
- discrete
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.ForbiddenTriples.k12_4
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_4 _ _ inferInstance hn)
---
## Statement

If a space $X$ [is discrete](../properties/discrete.md), then $X$ [is a D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

For any neighbourhood assignment $N$ take $D=X$. This set is closed
and discrete, and the sets $N(d)$ for $d\in D$ cover $X$ since each
contains its own point $d$. $\blacksquare$
