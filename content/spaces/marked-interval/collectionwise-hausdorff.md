---
value: false
status: lean
lean: TopologyByExample.MarkedInterval.not_collectionwiseHausdorff
---
Choose $x_n\in Q_n$ so that the points $x_n$ with $n>0$ form a
dense set in the ordinary interval. For example, take $x_{n+1}$
in the $n$-th member of a countable base of nonempty open sets.
Then $D=\{x_n:n\in\mathbb N\}$ is closed and discrete in the
marked interval. Indeed, $G$ is open and misses $D$, and $U_n$
meets $D$ in the singleton $\{x_n\}$, which is closed.

Suppose $A_n$ is an open neighbourhood of $x_n$ for each $n$.
Choose ordinary open neighbourhoods $V_n$ of $x_n$ such that
$V_n\cap G\subseteq A_n$. Some $x_n$ with $n>0$ lies in $V_0$.
Then $V_n\cap V_0$ meets $G$, so $A_n$ meets $A_0$. $\blacksquare$
