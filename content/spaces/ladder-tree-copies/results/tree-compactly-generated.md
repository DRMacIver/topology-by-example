---
name: The tree is compactly generated
order: 3
status: lean
lean: TopologyByExample.IntervalTree.instCompactlyGeneratedSpace
---
## Statement

The tree $Y$ is [compactly generated](../../../properties/k2-space.md).

## Proof

Let $A\subseteq Y$ be a set whose preimage under every continuous map from a compact Hausdorff space to $Y$ is closed.
Since $Y$ is [Hausdorff](tree-separation.md), $A\cap C$ is closed for every compact $C\subseteq Y$. We show that
$Y\setminus A$ is open.

Fix a node $t$. For each $\alpha$ such that $A$ meets $[t\alpha]$ choose $a_\alpha\in A\cap[t\alpha]$. Let $C$ consist
of $t$, all stops over $t$ and all the points $a_\alpha$.

*The set $C$ is compact.* It is closed. Indeed, $C\subseteq[t]$, every point of $[t]\setminus C$ lies in some
$[t\alpha]$, and $C$ has at most one point there. Let $c$ be an infinite sequence. If $t$ is not an initial segment of
$c$, then $C$ misses $[c|n]$ for $n$ the length of $t$. Otherwise $[c|n]\subseteq[t\alpha]$ for some $\alpha$ and all
large $n$, so $C\cap[c|n]\subseteq\{a_\alpha\}$. If $a_\alpha\ne c$, then $a_\alpha\notin[c|n]$ for large $n$. So $C$ is
[compact](tree-compact-sets.md).

*The complement of $A$ is open.* The set $A\cap C$ is closed. Let $t\notin A$. Then $V(t,\beta)$ misses $A\cap C$ for some
$\beta$. So no stop $s(t,\mu)$ with $\mu>\beta$ belongs to $A$. For $\alpha>\beta$ the set $A$ misses $[t\alpha]$, since
otherwise $a_\alpha\in A\cap C\cap V(t,\beta)$. Hence $V(t,\beta)$ misses $A$. In the same way, if $s(t,\lambda)\notin A$
and $\lambda>0$, then $V(t,\beta,\lambda)$ misses $A\cap C$ for some $\beta<\lambda$, and it misses $A$. $\blacksquare$
