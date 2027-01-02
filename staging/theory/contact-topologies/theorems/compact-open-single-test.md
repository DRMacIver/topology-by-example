---
name: 'A compact set and an open set detecting the identity make the homeomorphism group discrete'
kind: general
concerns:
  properties: [compact-open-homeo-group]
status: lean
lean: TopologyByExample.ContactRigid.discrete_of_test
---
## Statement

Let $X$ be a space, $K\subseteq X$ compact and $U\subseteq X$ open with
$K\subseteq U$. Suppose the identity is the only homeomorphism $f$ of $X$
with $f(K)\subseteq U$. Then the compact-open topology on the set of
homeomorphisms of $X$ is discrete. In particular the homeomorphisms form a
[topological group in the compact-open topology](../properties/compact-open-homeo-group.md).

## Proof

We show that the compact-open topology on the group is discrete. Let $e$ be a
homeomorphism. The set of homeomorphisms $f$ with $f(K)\subseteq e(U)$ is
open and contains $e$. If $f$ belongs to it, then
$e^{-1}f(K)\subseteq U$, so $e^{-1}f$ is the identity and $f=e$. Every group is a topological group in
the discrete topology.
$\blacksquare$
