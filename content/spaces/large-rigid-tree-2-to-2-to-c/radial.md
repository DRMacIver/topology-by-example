---
value: false
status: lean
lean: TopologyByExample.LargeRigidTree.not_radial
lean_proof: TopologyByExample.LargeRigidTree.not_radial ((ℝ × Set (Set ℝ)))
---
## Proof

Every open set containing the root contains some of its children, so the root lies in the closure of the set of other lists. The space is [perfectly normal](perfectly-normal.md) and points are closed, so the root is the intersection of countably many open sets $V_k$. Suppose that a well-ordered net of nonroot lists converged to the root. For each $k$ choose a stage $f(k)$ from which on the net stays in $V_k$. The terms at the stages $f(k)$ form a countable set, which is closed, as in the proof of [anticompactness](anticompact.md), and misses the root, so from some stage $a$ on the net avoids it. Then $f(k) < a$ for every $k$, so the term at stage $a$ lies in every $V_k$ and is the root, a contradiction. $\blacksquare$
