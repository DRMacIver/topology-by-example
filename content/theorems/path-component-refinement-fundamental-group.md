---
name: Refining a path component preserves the fundamental group
kind: general
concerns:
  properties: [path-connected, locally-path-connected, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.LocalOrderCover.fundamental
---
## Statement

For $x\in X$, the inclusion of the
[refined path component](path-component-refinement.md) $P^*$ of $x$
induces an isomorphism $\pi_1(P^*,x)\cong\pi_1(X,x)$.

## Proof

Every loop at $x$ and every homotopy of loops at $x$ take all their
values in the path component of $x$. The interval and the square are
locally path connected, so all these maps remain continuous with the
refined target topology. Thus every loop class lifts and two lifted
loops are homotopic relative to the endpoints whenever their
projections are. $\blacksquare$
