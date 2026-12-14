---
value: false
status: lean
lean: TopologyByExample.LargeRigidTree.not_lindelof
lean_proof: TopologyByExample.LargeRigidTree.not_lindelof ((ℝ × Set (Set ℝ)))
---
## Proof

Write $r(\varnothing) = 0$ for the root, and for a nonempty list $x$ let $r(x)$ be one more than the third coordinate of its most recent letter. For every list $x$, $u_x$-almost every letter has third coordinate larger than any given $n$, so $u_x$-almost all children of $x$ have $r > n + 1$. So a set of lists on which $r$ is bounded is closed. In particular $\{x : r(x) \le n\}$ is closed and, since all its subsets are closed, discrete. If the space were Lindelöf, each of these closed sets would be Lindelöf and discrete, hence countable, and then the whole space, their union, would be countable. It is uncountable. $\blacksquare$
