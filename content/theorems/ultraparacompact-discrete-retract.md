---
name: "Retracting onto a closed discrete subspace"
kind: general
concerns:
  properties: [ultraparacompact]
status: lean
lean: TopologyByExample.UltraparacompactSpace.discrete_retract
---
## Statement

Every nonempty closed discrete subspace $D$ of an
[ultraparacompact](../properties/ultraparacompact.md) space $X$
is a retract by a locally constant map.

## Proof

The open sets meeting $D$ in at most one point cover $X$, since
$D$ is closed and discrete. Take a pairwise disjoint open refinement
covering $X$. Send each member meeting $D$ to its unique point of $D$,
and every other member to a fixed point of $D$. This gives a locally
constant map fixing $D$ pointwise. $\blacksquare$
