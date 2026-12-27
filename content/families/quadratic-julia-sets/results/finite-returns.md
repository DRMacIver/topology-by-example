---
name: 'Continuous motion of finite return sets'
status: lean
lean: TopologyByExample.continuous_quadraticPeriodicPreimages
order: 34
---
## Statement

For fixed integers $n\ge0$ and $p\ge1$, the finite sets
$$
P_{n,p}(c)=\{z:f_c^{n+p}(z)=f_c^n(z)\}
$$
vary continuously in the Hausdorff metric.

## Proof

The equation is monic of degree $2^{n+p}$ in $z$ and includes
the fixed points of $f_c$ among its solutions. The solution set
is therefore nonempty and finite. Its graph is closed and the
solutions belong to $K_c$, so they stay bounded over bounded
parameter sets. By [closed projection](../../../theorems/closed-projection-compact-bounds.md)
applied to the part of the graph outside an open set,
containment in the open set persists under small perturbations.
Intersection with an open set persists by
[stability of isolated zeros](../../../theorems/persistence-of-isolated-zeros.md),
also when a root is multiple. These are the Vietoris continuity
conditions. To get a Hausdorff bound of $\varepsilon>0$, require
containment in the $\varepsilon$-neighbourhood of the original set
and intersection with each ball in a finite cover of that set
by balls of radius $\varepsilon/2$ centred on it. $\blacksquare$
