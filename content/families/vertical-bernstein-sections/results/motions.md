---
name: 'Limits of motions'
order: 10
status: lean
lean: TopologyByExample.VerticalBernstein.Motion.closed_embedding
---
## Statement

In the compact-open topology on both maps, the pairs $(g,g^{-1})$
of [motions](../index.md) form a closed subspace of $C(V,V)^2$.
In particular the motion group is completely metrizable.

## Proof

Composition is continuous since $V$ is locally compact Hausdorff,
so the equations saying that the two maps are mutual inverses
are closed conditions. For a fixed holomorphic curve $\gamma$,
convergence on compact sets gives locally uniform convergence after
composition with $\gamma$. The limit is still holomorphic by the
one-variable Weierstrass theorem. Apply this to both maps and all
curves. Finally $C(V,V)$ admits a complete metric by uniform convergence
on a countable exhaustion by compact balls. $\blacksquare$
