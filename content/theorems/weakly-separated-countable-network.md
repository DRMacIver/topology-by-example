---
name: Weakly separated spaces with a countable network are countable
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.WeaklySeparated.countable
concerns:
  properties: [countable-network, countable]
---
## Statement

A space $X$ is *weakly separated* if each $x\in X$ can be assigned an open neighbourhood $U_x$ such that $x\in U_y$ and $y\in U_x$ together imply $x=y$. Every weakly separated space with a [countable network](../properties/countable-network.md) is [countable](../properties/countable.md).

## Proof

Given a countable network $\mathcal N$, choose $N_x\in\mathcal N$ with $x\in N_x\subseteq U_x$ for each $x$. If $N_x=N_y$, then $x\in U_y$ and $y\in U_x$, so $x=y$. Thus $x\mapsto N_x$ injects $X$ into a countable set. $\blacksquare$
