---
value: false
status: lean
lean: TopologyByExample.LargeRigidTree.meagre
lean_proof: "fun h => h (TopologyByExample.LargeRigidTree.meagre (ℝ × Set (Set ℝ)))"
---
## Proof

Write $r(\varnothing) = 0$ for the root, and for a nonempty list $x$ let $r(x)$ be one more than the third coordinate of its most recent letter. For every list $x$, $u_x$-almost every letter has third coordinate larger than any given $n$, so $u_x$-almost all children of $x$ have $r > n + 1$. So each set $\{x : r(x) \le n\}$ is closed, and it has empty interior, since an open set containing a list $x$ contains $u_x$-almost all children of $x$. These countably many nowhere dense sets cover the space. $\blacksquare$
