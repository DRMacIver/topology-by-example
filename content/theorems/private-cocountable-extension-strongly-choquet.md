---
name: Strong Choquet property of private co-countable extensions
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.strongly-choquet, arg1.strongly-choquet]
  - [~result.strongly-choquet, arg2.strongly-choquet]
  - [~arg1.strongly-choquet, ~arg2.strongly-choquet, result.strongly-choquet]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.stronglyChoquetSpace_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.PrivateCocountableExtension.stronglyChoquetSpace_iff.mp h).1,
  fun h ↦ (TopologyByExample.PrivateCocountableExtension.stronglyChoquetSpace_iff.mp h).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.stronglyChoquetSpace_iff.mpr ⟨h, k⟩⟩
---
## Statement

Let $X$ and $N$ be nonempty. The [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ is [strongly Choquet](../properties/strongly-choquet.md) if and only if $X$ and $N$ are.

## Proof

*From $P(X,N)$ to $X$ and $N$.* The space $X$ and each copy of $N$ are
[retracts](../operators/private-cocountable-extension.md) of $P(X,N)$. The property passes to a retract $Z$ of a space
$Y$ under a continuous map $r$. Indeed, during a play on $Z$ the second player imagines a play on $Y$ in which she
follows a winning strategy. When the first player marks $z$ in the open set $U\subseteq Z$, she lets him mark $z$ in
$r^{-1}(U)\cap V'$, where $V'$ is her previous answer on $Y$, or $V'=Y$ at the start. If the strategy answers with $V$,
she plays $V\cap Z$. This is a subset of $U$, because $r$ fixes the points of $Z$. The sets played by the first player
on $Y$ have a common point $y$, and $r(y)$ lies in all sets that he played on $Z$.

*From $X$ and $N$ to $P(X,N)$.* Let $\pi$ be the projection onto $X$. As long as the first player marks points of $X$,
the second player follows a winning strategy on $X$ against the traces on $X$ of the sets played. If this strategy
answers with $V$ to the marked point $x$ and the trace $U\cap X$, she plays $U\cap\pi^{-1}(V)$. When a point of a copy is
marked for the first time, she continues with a winning strategy in this copy.

If a point of a copy is marked at some stage, then all later sets lie in this copy, and their intersection is
nonempty. Otherwise the traces on $X$ of the sets played form a play on $X$ that agrees with the winning strategy. So
these traces have a common point. $\blacksquare$
