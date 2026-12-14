---
value: false
status: lean
lean: TopologyByExample.LargeRigidTree.not_radial
lean_proof: TopologyByExample.LargeRigidTree.not_radial ((ℝ × Set (Set ℝ)))
---
## Proof

The root lies in the closure of the set of other lists. The singleton of the root is a countable intersection of open sets $V_k$, because the space is [perfectly normal](perfectly-normal.md). Suppose a well-ordered net of nonroot lists converged to the root. For each $k$ choose a stage $f(k)$ after which the net stays in $V_k$. The terms at the stages $f(k)$ form a countable set, which is closed and misses the root, so from some stage $a$ on the net avoids it. Then $a$ lies beyond every $f(k)$, so the term at stage $a$ lies in every $V_k$ and is the root, a contradiction. $\blacksquare$
