---
name: Pointwise function groups on closed ordinals
aliases: ['Ordinal function groups', '$C_p([0,\omega_\alpha],G)$']
parameters: 'an ordinal $\alpha$ and a nontrivial separable metrizable topological group $G$'
conditions:
  - id: countable-domain
    statement: '$\alpha=0$'
    lean: 'α = 0'
    implies: [small]
    implies_proof: 'by rw [h_countable_domain, Cardinal.aleph_zero]; exact Cardinal.aleph0_le_continuum'
  - id: uncountable-domain
    statement: '$\alpha>0$'
    lean: '0 < α'
  - id: first
    statement: '$\alpha=1$'
    lean: 'α = 1'
    implies: [uncountable-domain, small]
    implies_proof: 'by rw [h_first]; first | exact zero_lt_one | exact TopologyByExample.OrdinalFunction.one_le_continuum'
  - id: second
    statement: '$\alpha=2$'
    lean: 'α = 2'
    implies: [after-first]
    implies_proof: 'by rw [h_second]; exact one_lt_two'
  - id: after-first
    statement: '$\alpha>1$'
    lean: '1 < α'
    implies: [uncountable-domain]
    implies_proof: 'zero_lt_one.trans h_after_first'
  - id: small
    statement: '$\aleph_\alpha\le\mathfrak c$'
    lean: 'Cardinal.aleph α ≤ Cardinal.continuum'
  - id: larger
    statement: '$\mathfrak c<\aleph_\alpha$'
    lean: 'Cardinal.continuum < Cardinal.aleph α'
    implies: [after-first]
    implies_proof: 'Cardinal.aleph_lt_aleph.mp (TopologyByExample.OrdinalFunction.one_le_continuum.trans_lt h_larger)'
  - id: power
    statement: '$\aleph_\alpha=2^{\mathfrak c}$'
    lean: 'Cardinal.aleph α = 2 ^ Cardinal.continuum'
    implies: [larger]
    implies_proof: 'TopologyByExample.OrdinalFunction.power_large α h_power'
  - id: discrete
    statement: '$G$ is discrete'
    lean: DiscreteTopology G
    implies: [zero-dimensional, closed-real]
    implies_proof: 'by first | exact TopologyByExample.OrdinalFunction.discrete_target G | infer_instance'
  - id: zero-dimensional
    statement: '$G$ has a clopen base'
    lean: ZeroDimensionalSpace G
  - id: nondiscrete
    statement: '$G$ is nondiscrete'
    lean: '¬ DiscreteTopology G'
  - id: closed-real
    statement: '$G$ is homeomorphic to a closed subspace of the real line'
    lean: '(TopologyByExample.OrdinalFunction.RealTarget G)'
  - id: vector
    statement: 'the underlying space of $G$ admits a compatible real vector space structure'
    lean: TopologyByExample.RealVectorTopologySpace G
    implies: [nonconstant-path, nondiscrete]
    implies_proof: 'by first | exact TopologyByExample.OrdinalFunction.vector_has_path G | exact TopologyByExample.OrdinalFunction.vector_nondiscrete G'
  - id: nonconstant-path
    statement: '$G$ admits a nonconstant path'
    lean: '¬ TopologyByExample.TotallyPathDisconnectedSpace G'
lean:
  binders: '(α : Ordinal.{0}) (G : Type) [TopologicalSpace G] [AddGroup G] [IsTopologicalAddGroup G] [TopologicalSpace.MetrizableSpace G] [TopologicalSpace.SeparableSpace G] [Nontrivial G]'
  space: 'TopologyByExample.OrdinalFunction.Space α G'
  module: TopologyByExample.Spaces.OrdinalFunctionExamples
forms:
  subject: 'a pointwise function group on a closed ordinal'
references:
  - source: tkachuk-point-countable-pi-bases
    locator: 'Corollary 3.10, p. 60, and Theorem 3.24, p. 67'
    note: 'The corollary gives a point-countable π-base for real functions on ordinals. The theorem gives a different example of a W-space outside the specified Σ-products under additional cardinal arithmetic assumptions.'
  - source: qagt-v35n1-p1-tkachuk
    locator: 'Definition 6.8, p. 31, and Problem 59, p. 32'
    note: 'The question asks for a ZFC example of a W-space with no such embedding.'
---
## Definition

For an ordinal $\alpha$ let $\kappa=\omega_\alpha$ be the least
ordinal of cardinality $\aleph_\alpha$, and give $K=[0,\kappa]$ the
order topology. Let $G$ be a separable metrizable topological group
with at least two points. Write its operation additively, without
assuming commutativity.

The **pointwise function group**
$$
H_\alpha(G)=C_p(K,G)
$$
consists of all continuous functions $f:K\to G$ with
[pointwise operations](values/group.md) and the subspace topology
from $G^K$. A basic neighbourhood specifies open conditions at
finitely many points of $K$.

## Description

These groups are [$W$-spaces](values/game.md) with
[point-finite $\pi$-bases](results/pi-base.md). Their
[weight, character, density and extent](results/invariants.md)
are all $\aleph_\alpha$, and they satisfy the
[countable chain condition](values/ccc.md).

There are two thresholds. At $\alpha=1$ the groups
[lose normality, countable paracompactness and realcompactness](results/countability.md).
At $\alpha=2$ they [cease to embed](results/sigma.md) in any
$\Sigma$-product of first countable spaces. Thus
[$C_p([0,\omega_2],\mathbb R)$](../../spaces/ordinal-function-second-vector/index.md)
is a Hausdorff completely regular $W$-space with no such embedding.
In fact [interval indicators alone](results/steps.md) together with
the zero function already rule out the embedding.

The real-valued groups are [metacompact](values/metacompact.md),
including the [case $\alpha=1$](../../spaces/cp-omega-one-plus-one/index.md).
The same holds for all discrete targets, which give
[zero-dimensional groups](values/zero-dimensional.md).
