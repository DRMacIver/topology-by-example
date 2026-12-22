---
value: true
status: lean
lean: TopologyByExample.CountableClosureInterval.tight
---
Take $x\in\overline A$ in $X$. If $x\in A$ use the singleton $\{x\}$.
Otherwise choose a countable subset $D$ of $A$ dense in the subspace
topology from $J$, using second countability of $J$.

Each neighbourhood of $x$ in $X$ contains a neighbourhood
$\{x\}\cup(U\setminus C)$ for some open neighbourhood $U$ of $x$
in $J$ and some countable closed subset $C$ of $J$. Thus
$U\setminus C$ meets $A$, since $x\notin A$. This difference is open
in $J$ and therefore also meets $D$. Hence $x$ lies in the closure
of $D$ in $X$. $\blacksquare$
