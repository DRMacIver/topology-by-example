---
name: 'A compact test for the inverse image of a point'
kind: general
status: lean
lean: TopologyByExample.CompactOpenHomeoGroup.inverse_control
concerns:
  properties: [compact-open-homeo-group, t2]
---
## Statement

Let $p$ belong to a Hausdorff space $X$. Give $\mathrm{Homeo}(X)$
the compact-open topology and suppose that $e\mapsto e^{-1}(p)$ is
continuous at the identity. For each open neighbourhood $V$ of $p$
there are a compact set $K$ and a neighbourhood $U$ of $p$ such
that $e^{-1}(p)\in V$ whenever $e\in\mathrm{Homeo}(X)$ satisfies
$$
x\in K\quad\Longrightarrow\quad
e(x)=x\ \text{ or }\ \{x,e(x)\}\subseteq U.
$$

## Proof

Suppose that no pair $K,U$ works. Direct the finite sets of such
pairs by inclusion. At each stage take the union of the compact
sets and the intersection of the neighbourhoods in the finite list.
Choose a homeomorphism satisfying the displayed test for this union
and intersection but with $e^{-1}(p)\notin V$.

The resulting net converges to the identity. Indeed let $C$ be
compact and $W$ open with $C\subseteq W$. If $p\in C$, include
$(C,W)$ in the list. From that stage on, every point of $C$ is
fixed or sent into $W$. If $p\notin C$, include $(C,X\setminus C)$.
From then on all points of $C$ are fixed. This proves convergence
on each subbasic neighbourhood and contradicts continuity at the
identity. $\blacksquare$
