---
name: Homogeneous compactum of cellularity ℵ₁
aliases:
  - Row space of cellularity ℵ₁
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
lean:
  type: TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne
  module: TopologyByExample.Spaces.HomogeneousCellularity.Properties
forms:
  subject: the homogeneous compactum of cellularity $\aleph_1$
---
## Definition

Fix $\kappa = \aleph_1$ and $\lambda = 2^{\aleph_1}$, and let $\Theta = \kappa^+ = \aleph_2$.
Let $B_\kappa = \{\text{blank}\} \cup \kappa$ be the one-point compactification of the discrete
space of size $\kappa$, with $\text{blank}$ as the point at infinity.

By transfinite recursion over ordinals $\alpha < \Theta$, define a hierarchy of *rows* $R = \bigcup_{\alpha < \Theta} R_\alpha$.
At level $\alpha$, each row $r \in R_\alpha$ is specified by:
- a family $(\varphi_{r, i})_{i \in \kappa}$ of finite disjunctive normal form formulas whose literals test whether earlier rows $s \in \bigcup_{\beta < \alpha} R_\beta$ take or avoid a chosen non-blank value in $\kappa$; and
- a copy index $c \in \lambda$, so that each gating specification occurs with $\lambda$ distinct copies.

The **homogeneous compactum of cellularity $\aleph_1$** is the subspace $X \subseteq B_\kappa^R$
consisting of all functions $x : R \to B_\kappa$ such that whenever $x(r) = i \in \kappa$, the
gating formula $\varphi_{r, i}$ evaluates to true at $x$.

## Description

Because each gating condition is a closed constraint depending on finitely many earlier coordinates,
$X$ is a closed subspace of the compact Hausdorff zero-dimensional product $B_\kappa^R$. Hence $X$
is [compact](compact.md), [Hausdorff](t2.md), and [zero-dimensional](zero-dimensional.md).

A back-and-forth construction of partial isomorphisms between subsets of rows of cardinality at most
$\kappa$, closed under formula dependencies, shows that $X$ is [homogeneous](homogeneous.md).
The space is [infinite](finite.md), [disconnected](connected.md), and has a
[non-torsion homeomorphism group](torsion-homeomorphism-group.md). A single level-0 row with
identically true gating formulas yields $\aleph_1$ pairwise disjoint nonempty clopen sets, so $X$
fails the [countable chain condition](countable-chain-condition.md). In particular, since
[compact topological groups satisfy the countable chain condition](../../theorems/compact-admits-group-implies-ccc.md),
$X$ admits no compatible topological group structure.
