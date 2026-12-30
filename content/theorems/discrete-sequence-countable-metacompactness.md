---
name: A discrete sequence obstructing countable metacompactness
kind: general
concerns: {properties: [countably-metacompact, countably-paracompact, normal]}
status: lean
lean: TopologyByExample.Independence.InseparableSequence.not_countablyMetacompact
---
## Statement

Let $(D_n)_{n<\omega}$ be pairwise disjoint subsets of $X$ whose
every subunion is closed. Suppose that for every choice of open
$U_n\supseteq D_n$ the intersection $\bigcap_n U_n$ is nonempty.
Then $X$ is not [countably metacompact](../properties/countably-metacompact.md).

## Proof

The tails $F_n=\bigcup_{m\ge n}D_m$ are decreasing closed sets with
empty intersection. In a countably metacompact space these admit open
supersets with empty intersection. Indeed, take a point-finite open
refinement of the cover by $X\setminus F_n$, and assign each member
to some index whose open set contains it. The union of members assigned
indices larger than $n$ contains $F_n$ but each point drops out
eventually. Applying this to the tails contradicts the assumption. $\blacksquare$
