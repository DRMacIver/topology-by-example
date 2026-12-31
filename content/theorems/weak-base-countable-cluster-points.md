---
name: 'Weak bases and countable $cs^*$-character'
kind: general
concerns:
  properties: [weakly-first-countable, countable]
status: lean
lean: TopologyByExample.Alpha.CountableCsStar.of_clusterPt
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md).
For each $x$ suppose the nonisolated points of $X$ that cannot be
separated from $x$ by disjoint neighbourhoods form a
[countable](../properties/countable.md) set $D_x$.

Then there is a countable family $\mathcal L_x$ such that for every
open neighbourhood $U$ of $x$ and every infinite set $S$ converging
to $x$, some member of $\mathcal L_x$ lies in $U$ and meets $S$
infinitely often. Here convergence means that each neighbourhood
of $x$ misses only finitely many points of $S$.

## Proof

Fix a decreasing weak base $B_n(y)$ at each $y$. Write $\uparrow A$
for the intersection of the open sets containing $A$. Equivalently,
$z\in{\uparrow A}$ means that $\overline{\{z\}}$ meets $A$. Take
$\mathcal L_x$ to consist of $\uparrow\{x\}$ and all
$\uparrow B_n(y)$ for $y\in D_x$.

Suppose no member inside $U$ meets $S$ infinitely often.
Then $T=S\setminus{\uparrow\{x\}}$ is infinite.
For every $y\in U$ there is some $n$ for which
$\uparrow B_n(y)$ meets $S$ only finitely. For $y\in D_x$ take
$B_n(y)\subseteq U$. At an isolated point use the open singleton.
In the remaining case choose $B_n(y)$ inside an open neighbourhood
disjoint from a neighbourhood of $x$.

Put $E=\bigcup_{z\in T}\overline{\{z\}}$. For $y\in U\setminus E$,
choose $n$ as above. Only finitely many of the singleton closures
in this union meet $B_n(y)$. A later weak basic set stays inside
$U$ and avoids all these finitely many closed sets. Thus $U\setminus E$
is open by the weak base criterion. It contains $x$ and misses $T$,
contradicting convergence. $\blacksquare$
