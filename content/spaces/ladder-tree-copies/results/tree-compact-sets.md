---
name: Compact sets of the tree
order: 2
status: lean
lean: TopologyByExample.IntervalTree.isCompact_iff
---
For an infinite sequence $c$ of countable ordinals write $c|n$ for its first $n$ terms.

## Statement

A closed set $A\subseteq Y$ is compact if and only if for every infinite sequence $c$ of countable ordinals there is an
$n$ with $A\cap[c|n]\subseteq\{c\}$.

## Proof

*If $A$ is compact.* The point $c$ is isolated and is the only point in all the sets $[c|n]$. As these sets are
[closed](tree-separation.md), the sets $\{c\}\cup(Y\setminus[c|n])$ form an increasing open cover of $Y$. One of them
contains $A$.

*If the condition holds.* Let $\mathcal U$ be a family of open sets covering $A$. Call $D\subseteq Y$ *good* if finitely
many members of $\mathcal U$ cover $A\cap D$. Subsets and finite unions of good sets are good. Moreover, let $x\in Y$ and
suppose that $D\setminus V$ is good for every open $V$ containing $x$. Then $D$ is good. For $x\in A$ take
$V\in\mathcal U$, and for $x\notin A$ take $V=Y\setminus A$.

Let $t$ be a node such that all $[t\alpha]$ are good. We show that $[t]$ is good. Let $L(t,\lambda)$ consist of the stops
$s(t,\mu)$ with $\mu\le\lambda$ and the sets $[t\alpha]$ with $\alpha\le\lambda$. First $L(t,\lambda)$ is good for
every $\lambda$, by induction on $\lambda$. Let $V$ be an open set containing $s(t,\lambda)$. If $\lambda=0$, then
$L(t,\lambda)\setminus V\subseteq[t0]$. Otherwise $V(t,\beta,\lambda)\subseteq V$ for some $\beta<\lambda$, and
$L(t,\lambda)\setminus V\subseteq L(t,\beta)\cup[t\lambda]$. In both cases $L(t,\lambda)\setminus V$ is good, and so
$L(t,\lambda)$ is good. Now let $V$ be an open set containing $t$. Then $V(t,\beta)\subseteq V$ for some $\beta$, and
$[t]\setminus V\subseteq L(t,\beta)$ is good. Hence $[t]$ is good.

Suppose that $Y=[\varnothing]$ is not good. By the previous paragraph we can choose successively
$c_0,c_1,\dots$ so that no $[c|n]$ is good, where $c=(c_0,c_1,\dots)$. But for some $n$ the set $A\cap[c|n]$ has at most
one point, and $[c|n]$ is good. This contradiction shows that finitely many members of $\mathcal U$ cover $A$.
$\blacksquare$
