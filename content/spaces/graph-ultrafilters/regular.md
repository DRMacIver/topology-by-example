---
value: true
status: lean
lean: instance
---
Every basic neighbourhood of a branch is closed, since any other graph
meets that branch’s graph in only finitely many points and $p$ has a
neighbourhood missing the branch and its graph.

For an open neighbourhood $U$ of $p$, choose $\alpha<\omega_1$ bounding
all indices of omitted branches. Keep $p$, the branches of index
$\beta>\alpha$, and precisely the grid points $(n,m)\in U$ with
$m>f_\alpha(n)$. This is open because the retained branches eventually
lie above $f_\alpha$. Its complement is open because each omitted graph
eventually lies on or below $f_\alpha$. This gives a closed neighbourhood
of $p$ inside $U$. $\blacksquare$
