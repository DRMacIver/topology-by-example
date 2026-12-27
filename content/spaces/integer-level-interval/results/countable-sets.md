---
name: Closedness of countable sets
order: 1
status: lean
lean: TopologyByExample.IntegerLevelInterval.countableClosed
---
## Statement

Every countable subset of $X$ is closed.

## Proof

Let $A\subseteq X$ be countable. Take $V=I$ and let $C$ be the
projection of $A$ onto $I$. These choices witness openness of
$X\setminus A$ at every one of its points. $\blacksquare$
