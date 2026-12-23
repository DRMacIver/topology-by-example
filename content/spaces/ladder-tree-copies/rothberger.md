---
value: true
status: lean
lean: TopologyByExample.LadderTreeCopies.rothberger
---
It suffices to show that $K$ is Rothberger. A sequence of open covers of $X$ can then be divided into infinitely many
infinite subsequences, one for each copy of $K$ and one for $p$.

Let $(\mathcal U_n)$ be a sequence of open covers of $K$. Choose $U_0\in\mathcal U_0$ containing $\infty$. Then
$C=K\setminus U_0$ is a compact subset of $Y$. Call a set $D\subseteq Y$ *good* if for every $N$ there are an $M\ge N$ and
sets $U_n\in\mathcal U_n$ for $N\le n<M$ that cover $C\cap D$. We show that $Y$ is good. Taking $N=1$ then gives the
required choice.

Subsets of good sets are good. The union of two good sets is good, by using consecutive intervals of indices. Let $x\in Y$
and suppose that $D\setminus V$ is good for every open $V$ containing $x$. Then $D$ is good. Indeed, given $N$, choose
$U_N\in\mathcal U_N$ containing $x$ and use the goodness of $D\setminus U_N$ for $N+1$. For every infinite sequence $c$ there
is an $n$ with $C\cap[c|n]\subseteq\{c\}$, by the [description of compact sets](results/tree-compact-sets.md). As a set with
at most one point is good, $[c|n]$ is good.

Let $t$ be a node such that all $[t\alpha]$ are good. As in the
[proof about compact sets](results/tree-compact-sets.md), the properties above imply that $[t]$ is good. First the set
$L(t,\lambda)$ of the stops $s(t,\mu)$ and the sets $[t\alpha]$ with $\mu,\alpha\le\lambda$ is good, by induction on
$\lambda$. For an open set $V$ containing $s(t,\lambda)$, the set $L(t,\lambda)\setminus V$ lies in $[t\lambda]$ or in
$L(t,\beta)\cup[t\lambda]$ for some $\beta<\lambda$. Then $[t]$ is good, since for an open set $V$ containing $t$ the set
$[t]\setminus V$ lies in some $L(t,\beta)$.

If $Y=[\varnothing]$ were not good, we could choose an infinite sequence $c$ such that no $[c|n]$ is good. This is a
contradiction. $\blacksquare$
