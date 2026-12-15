---
value: false
status: lean
lean: TopologyByExample.LargeRigidTree.not_countablyTight
lean_proof: TopologyByExample.LargeRigidTree.not_countablyTight ((ℝ × Set (Set ℝ)))
---
## Proof

For a countable set $S$ of lists, the second coordinates of the most recent letters of the nonempty members of $S$ form a countable set $M$. For every list $x$, $u_x$-almost every letter has second coordinate outside $M$, so $u_x$-almost all children of $x$ lie outside $S$. Hence the complement of $S$ is open: every countable set is closed. Every open set containing the root contains some of its children, so the root lies in the closure of the set of all other lists. It lies in the closure of no countable subset of that set, since such a subset is closed. $\blacksquare$
