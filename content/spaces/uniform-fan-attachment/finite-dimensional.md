---
value: false
status: lean
lean: TopologyByExample.UltrafilterAttachment.uniform_not_finiteDimensionalSpace
---
We show that for every $n\ge0$ some open cover by $n+2$ sets has no open shrinking of order at most $n+1$.

Choose distinct points $c_0,\dots,c_{n+1}\in A$ and put $U_i=X\setminus\{c_j:j\ne i\}$. Each $U_i$ is open: its
trace on $D$ is $D$, and its trace on $A$ is cofinite, hence cocountable, so it belongs to $\mathcal F$. The sets
$U_i$ cover $X$: the point $c_i$ lies in $U_i$ and every other point lies in all of them.

Suppose $V_i\subseteq U_i$ are open sets covering $X$. The point $c_j$ lies in some $V_i\subseteq U_i$, and
$c_j\in U_i$ forces $i=j$. So $c_j\in V_j$ for each $j$, and by the definition of the topology each $V_j$ meets
$A$ in a member of $\mathcal F$. The intersection of these $n+2$ members of $\mathcal F$ is a member of
$\mathcal F$, hence nonempty, so some point lies in all of $V_0,\dots,V_{n+1}$. Thus every such shrinking has
order at least $n+2$. So the covering dimension exceeds $n$ for every $n$, and the space is not
finite-dimensional. $\blacksquare$
