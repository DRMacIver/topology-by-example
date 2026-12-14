---
name: Every linearly orderable space has torsion-free fundamental groups
kind: implication
hypotheses: [linearly-orderable]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.linearlyOrderable_torsionFreeFundamentalGroup
---
## Statement

Every [linearly orderable](../properties/linearly-orderable.md) topological space has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

In any linearly orderable space, every loop based at $x \in X$ has compact connected image, which is an order-complete closed interval containing $x$ and contracts to $x$ within itself. Thus $\pi_1(X, x)$ is trivial for every $x \in X$, and hence torsion-free. $\blacksquare$
