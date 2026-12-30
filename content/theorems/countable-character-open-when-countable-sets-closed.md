---
name: Countable outer character forces openness when countable subsets are closed
kind: general
concerns: {properties: [countable-sets-closed, has-compact-set-of-countable-character]}
status: lean
lean: TopologyByExample.ColourGraph.open_of_countable_character
---
## Statement

Let all [countable subsets be closed](../properties/countable-sets-closed.md)
in $X$. Every $K\subseteq X$ with a countable neighbourhood base in
$X$ is open.

## Proof

Suppose $K$ is not open. Pick one point outside $K$ from each member
of its countable neighbourhood base. The set of chosen points is
closed. Its complement is a neighbourhood of $K$ containing no member
of the base. $\blacksquare$
