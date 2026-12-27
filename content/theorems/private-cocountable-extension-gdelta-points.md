---
name: "Original points of a private co-countable extension fail to be $G_\\delta$"
kind: transfer
operator: private-cocountable-extension
clauses:
  - [~result.gdelta-points]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.no_gdeltaPoints
---
## Statement

For nonempty $X,N$, the [private co-countable extension](../operators/private-cocountable-extension.md)
of $X$ by $N$ fails to have [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Take $x\in X$. Each open neighbourhood of $x$ contains all
but countably many copies of $N$ belonging to $x$. A countable
intersection of such neighbourhoods still contains a copy and
therefore cannot be the singleton $\{x\}$. $\blacksquare$
