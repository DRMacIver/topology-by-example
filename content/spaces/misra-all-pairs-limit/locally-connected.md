---
value: false
status: lean
lean: TopologyByExample.MisraAllPairs.not_locallyConnectedSpace
---
## Proof

Extend the whole initial stage $X_0$ through the later stages using only the corresponding single-sheet apex tails in each new copy. This gives an open limit subset $O$ containing $X_0$. Fix $x\in X_0$.

Suppose that $C$ is a connected open neighbourhood of $x$ contained in $O$. Its preimage in $X_1$ meets a fresh point $y$ in the copy attached along $(x,x)$. Every non-apex point of an attached copy has a clopen neighbourhood avoiding the old space. Thus a clopen subset $W$ of $X_1$ contains $y$ and omits $x$.

Write $O_1$ for the trace of $O$ on $X_1$. The disjoint open sets $O_1\cap W$ and $O_1\setminus W$ extend by apex tails to disjoint open subsets of the limit. Tail extension preserves unions and agrees with restarting at a later stage, so these two extensions cover $O$. The first meets $C$ at $y$ and the second meets it at $x$, contradicting connectedness. Hence $x$ has no connected open neighbourhood inside $O$. $\blacksquare$
