---
value: true
status: lean
lean: TopologyByExample.DyadicTelescope.simplyConnected
---
## Proof

Let $T_n$ be the part of the telescope of height at most $n$.
It deformation retracts onto the sphere at height $n$. Push points
up to a moving minimum height, applying $f$ at each seam. More
precisely, to move the minimum height from $k$ to $k+1$, at time
$t\in[0,1]$ send
$$
q_m(x,s)\longmapsto
\begin{cases}
q_k(f^{k-m}(x),t)&m<k,\\
q_k(x,\max(s,t))&m=k,\\
q_m(x,s)&m>k.
\end{cases}
$$
These formulas agree across the seams. They give a continuous homotopy
since the product of the quotient map with the identity of the compact
interval is a quotient map. Concatenate these homotopies for $0\le k<n$.

Every pair of points and every loop lies in some $T_n$ by boundedness
of the height on compact sets. Each $T_n$ is simply connected since
$S^5$ is. Thus the telescope is path connected and every loop contracts.
$\blacksquare$
