---
name: 'How many points can fail to be limits of injective sequences?'
kind: general
concerns:
  properties: [sigma-locally-finite-network, has-nontrivial-convergent-sequence, lindelof]
status: lean
lean: TopologyByExample.NodecOrbit.Network.exceptional
---
## Statement

In a space with a [σ-locally finite network](../properties/sigma-locally-finite-network.md),
at most $L(X)$ points fail to be limits of injective sequences.
Here $L(X)$ is the Lindelöf degree, with lower bound $\aleph_0$.
In particular, if $X$ has [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md),
then $L(X)=\max(\aleph_0,|X|)$.

## Proof

Cover the exceptional points by the
[locally finite sets $D_n$](network-injective-sequence-layers.md).
For each $n$ cover $X$ by open sets meeting $D_n$ in finite sets.
Take a subcover of size at most $L(X)$. Its intersections with $D_n$
give $|D_n|\le L(X)$. Countably many such sets have total size at
most $L(X)$.

If every point is exceptional this gives $|X|\le L(X)$. Conversely,
one cover member per point suffices in every space. $\blacksquare$
