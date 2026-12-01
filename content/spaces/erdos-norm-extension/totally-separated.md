---
value: false
status: lean
lean: TopologyByExample.ErdosNormExtension.not_totallySeparatedSpace
---
Let $U$ be clopen in $Y$ with $p\in U$. Extend $U$ to an ambient open set
$O$. In $C^{\mathbb N}$ choose a clopen neighbourhood $V$ of zero whose
height-one section lies in $O$. This is possible because $C^{\mathbb N}$
is zero-dimensional. Put
$$W=\{x\in E_d:(x_n)_n\in V,\ \lVert x\rVert<1,\ g(x)\notin U\}.$$
This set is open. It is also closed: replacing $\lVert x\rVert<1$ by
$\lVert x\rVert\le1$ does not change it, since graph points over $V$ at
height one belong to $U$. It is bounded. If $g(0)\notin U$, then $0\in W$,
contradicting the [bounded-clopen obstruction in $E_d$](../complete-erdos-space/results/clopen-unbounded.md).
Thus every clopen set containing $p$ contains $g(0)$ as well. These points
are distinct, so $Y$ is not totally separated. $\blacksquare$
