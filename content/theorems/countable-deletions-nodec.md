---
name: Countable deletions and nowhere dense sets
kind: general
concerns:
  properties: [nodec, hereditarily-lindelof, countable-sets-closed]
status: lean
lean: TopologyByExample.CountableDeletion.nodec
---
## Statement

Let $X$ be a [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
space in which every nowhere dense set is countable. Give the same
set the topology with basis all $V\setminus C$, where $V$ is open
in $X$ and $C$ is countable. Then the resulting space $X'$ is
[nodec](../properties/nodec.md).

## Proof

Let $A$ be nowhere dense in $X'$ and let $U$ be the complement of
its closure in $X'$. Around each $x\in U$ choose an open set $V_x$
of $X$ containing $x$ such that $V_x\setminus U$ is countable.

The union $W=\bigcup_{x\in U}V_x$ is Lindelöf in $X$, so countably
many of these sets suffice to cover it. Hence $W\setminus U$ is
countable. Since $U$ is dense in the finer topology, $W$ is dense
in $X$. Thus $X\setminus W$ is nowhere dense in $X$, so countable.

Now $A\subseteq(X\setminus W)\cup(W\setminus U)$ is countable,
hence closed in $X'$. $\blacksquare$
