---
name: Closed partitions of locally connected strongly Choquet spaces
kind: implication
hypotheses: [connected, locally-connected, strongly-choquet]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.StronglyChoquetSpace.sigmaConnected
---
## Statement

Every [connected](../properties/connected.md),
[locally connected](../properties/locally-connected.md),
[strongly Choquet](../properties/strongly-choquet.md) space is
[σ-connected](../properties/sigma-connected.md).

## Proof

Write $X$ as a disjoint union of closed sets $F_n$ for $n\in\mathbb N$.
Let $B$ consist of the points that are interior to none of the $F_n$.

Every open set $U$ meeting $B$ meets $B\setminus F_n$ for each $n$.
Indeed, suppose $U\cap B\subseteq F_n$. Choose a connected open
neighbourhood $W\subseteq U$ of a point of $U\cap B$. It cannot be
contained in $F_n$, so it meets some $F_m$ with $m\ne n$. Every point
of $W\cap F_m$ is then interior to $F_m$. This makes $W\cap F_m$ a
nonempty proper clopen subset of $W$, a contradiction.

If $B$ were nonempty, the first player in the strong Choquet game could
always mark a point of $B$ in the preceding reply and outside $F_n$ at
round $n$, starting with $X$. Removing $F_n$ from the preceding reply
gives a legal open move. The intersection of all these moves is empty,
contradicting the second player's winning strategy. Hence $B$ is empty.
Each $F_n$ is open as well as closed, so at most one is nonempty. $\blacksquare$
