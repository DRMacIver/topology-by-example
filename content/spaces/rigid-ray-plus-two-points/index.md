---
name: Closed-ray $\omega_1$ plus two isolated points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RigidRayPlusTwoPoints.Space
  module: TopologyByExample.Spaces.NonHausdorffCounterexamples
forms:
  subject: closed-ray $\omega_1$ plus two isolated points
---
## Definition

Take the disjoint union of the first uncountable ordinal $\omega_1$ with the
closed-ray (upper-set) topology — where a subset $U \subseteq \omega_1$ is open
if and only if $\alpha \in U$ and $\alpha \le \beta$ imply $\beta \in U$ —
together with a two-point discrete space $\{p, q\}$.

## Description

The summand $\omega_1$ is connected (any two nonempty upper sets meet), whereas
$\{p\}$ and $\{q\}$ are clopen singletons, so every autohomeomorphism maps
$\omega_1$ onto itself as an order automorphism. Since $\omega_1$ is
well-ordered, its only order automorphism is the identity; thus every
autohomeomorphism fixes $\omega_1$ pointwise.

Consequently the space has the
[homeomorphism fixed-point property](homeomorphism-fixed-point-property.md)
(every autohomeomorphism fixes $0 \in \omega_1$) and is
[not homogeneous](homogeneous.md). Swapping $p$ and $q$ while fixing $\omega_1$
shows that it is [not rigid](rigid.md), while any autohomeomorphism fixing $p$
must also fix $q$ and all of $\omega_1$, so the space
[lacks nontrivial point stabilizers](nontrivial-point-stabilizers.md).
