---
name: The tree is Hausdorff
order: 1
status: lean
lean: TopologyByExample.IntervalTree.instT2Space
---
## Statement

The tree $Y$ is Hausdorff.

## Proof

*Clopen sets.* Each $[t]$ is open. We show that it is closed. Let $r$ be a node with $r\notin[t]$, or a node with a stop
$s(r,\lambda)\notin[t]$. If $r$ is not an initial segment of $t$, then $t$ is not one of $r$ either, so $[r]$ misses
$[t]$. If $r$ is a proper initial segment of $t$, then $[t]\subseteq[r\alpha]$ for some $\alpha$. Then $V(r,\alpha)$ misses
$[t]$. For the stop take $V(r,\alpha,\lambda)$ if $\alpha<\lambda$, and any $V(r,\beta,\lambda)$ if
$0<\lambda\le\alpha$. Infinite sequences and stops with $\lambda=0$ are isolated.

The set $L(t,\beta)=[t]\setminus V(t,\beta)$ consists of the stops $s(t,\mu)$ and the sets $[t\alpha]$ with
$\mu,\alpha\le\beta$. It is open, and $V(t,\beta)$ is open too. So both are open and closed.

*Separation.* Let $x\ne y$. If some $[t]$ contains exactly one of them, then $[t]$ and its complement separate $x$ and
$y$. Otherwise both have the same finite initial segments. As $x\ne y$, there is a node $t$ such that each of $x,y$ is $t$
or a stop over $t$. A stop $s(t,\lambda)$ is separated from $t$, and from $s(t,\mu)$ with $\mu>\lambda$, by
$L(t,\lambda)$ and its complement. $\blacksquare$
