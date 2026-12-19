---
name: Adaptive selection from covers of finite or compact sets
kind: general
concerns:
  properties: [rothberger, omega-rothberger, k-rothberger]
status: lean
lean: TopologyByExample.CoverGames.target_adaptive
---
## Statement

Fix one of the following three classes of targets in $X$ and assume
the corresponding selection principle.

* For singletons use [Rothberger](../properties/rothberger.md).
* For finite sets use [$\omega$-Rothberger](../properties/omega-rothberger.md).
* For compact sets use [$k$-Rothberger](../properties/k-rothberger.md).

At each state $s$ in a set $S$, let $(A(s,j))_{j\in\mathbb N}$ be
an open cover of the indicated kind. Thus each target lies in a
single member, and in the last two cases all members must be proper
subsets of $X$. Fix $s_0\in S$ and $T:S\times\mathbb N\to S$.

There are choices $j_n\in\mathbb N$ such that, with
$s_{n+1}=T(s_n,j_n)$, each target lies in $A(s_n,j_n)$ for some $n$.

## Proof

Let $Y$ be the set of targets. We can assume $Y$ is nonempty since
otherwise any choices work. Equip $Y$ with the topology having as basis
$$[U]=\{K\in Y:K\subseteq U\}$$
for open $U\subseteq X$. Indeed $[X]=Y$ and
$[U]\cap[V]=[U\cap V]$.

Then $Y$ is Rothberger. Given a sequence of open covers of $Y$, if
any cover contains $Y$ itself, select that member there and choose
arbitrarily elsewhere. Otherwise, for each cover $\mathcal V$ take
all open sets $U\subseteq X$ for which $[U]$ lies in some member of
$\mathcal V$. These sets form a cover of the required kind by the
basis property, and none is $X$. Select one such $U$ from each
resulting cover of $X$ so that every target lies in some selected
$U$. Choosing a corresponding member of $\mathcal V$ containing
$[U]$ at each turn covers $Y$.

Apply [adaptive selection for open covers](adaptive-open-cover-selection.md)
on $Y$ to the covers by $[A(s,j)]$. The resulting choices cover
$Y$, as required. $\blacksquare$
