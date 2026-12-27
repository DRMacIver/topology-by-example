---
name: 'Normality from small initial segments'
order: 12
status: lean
lean: TopologyByExample.OrdinalTail.slim_normal
when: [slim, long]
---
## Statement

Suppose $\operatorname{cf} I>\aleph_1$ and each proper initial
segment of $I$ has size at most $\aleph_1$. Then $G$ is normal.

## Proof

Let $A$ and $B$ be disjoint closed subsets of $G$. Suppose a
point $z$ of the [ambient group](ambient.md) $E$ lies in both
closures there. For each $\alpha<\omega_1$ in turn, choose
$x_\alpha\in A$ and $y_\alpha\in B$ agreeing with $z$ on a
countable test, then choose $b_\alpha$ above all preceding
bounds and above [stabilisation points](levels.md) for both
chosen elements.

For the test at stage $\alpha$, include $\infty$ and, for each
$\xi<\alpha$, all coordinates below $b_\xi$ whose indices in
a fixed injection of that segment into $\omega_1$ are below
$\alpha$. These tests are countable and increasing.

The bounds $b_\alpha$ have a supremum $b$ in $I$ by cofinality.
Every coordinate below $b$ is eventually tested, and at and above
$b$ all chosen elements have value $z(\infty)$. Reset $z$ from
$b$ onwards to $z(\infty)$. The resulting point belongs to $G$,
since clipping sends $u=\{\infty\}$ to $t_b$ and old generators
to old generators. Both sequences converge to this point, since
any countable test below $b$ is included by one stage. This
contradicts disjointness.

The ambient closures are therefore disjoint. The Lindelöf
Hausdorff P-space $E$ is [normal](../../../theorems/p-space-lindelof-normal.md),
so its separating neighbourhoods restrict to the required ones in $G$. $\blacksquare$
