---
name: 'Weak powers of a group with an isolated point'
aliases: ['Mixed weak powers']
parameters: 'an infinite set $I$, a nontrivial connected metrizable topological group $G$ and a subset $L$ of $I$'
conditions:
  - id: finite
    statement: '$L$ is finite'
    lean: '(Set.Finite L)'
    implies: [small]
    implies_proof: 'TopologyByExample.WeakProduct.Switch.finite_small h_finite'
  - id: infinite
    statement: '$L$ is infinite'
    lean: '(Set.Infinite L)'
  - id: small
    statement: '$|L|<|I|$'
    lean: '#L < #I'
  - id: full
    statement: '$|L|=|I|$'
    lean: '#L = #I'
    implies: [infinite]
    implies_proof: 'TopologyByExample.WeakProduct.Switch.full_infinite h_full'
  - id: countable
    statement: '$I$ is countable'
    lean: 'Countable I'
  - id: uncountable
    statement: '$I$ is uncountable'
    lean: 'Uncountable I'
  - id: continuum
    statement: '$|I|=\mathfrak c$'
    lean: '#I = 𝔠'
    implies: [uncountable]
    implies_proof: 'TopologyByExample.WeakProduct.Switch.uncountable_of_continuum h_continuum'
  - id: separable
    statement: '$G$ is separable'
    lean: 'TopologicalSpace.SeparableSpace G'
  - id: sigma-compact
    statement: '$G$ is σ-compact'
    lean: 'SigmaCompactSpace G'
    implies: [separable]
    implies_proof: 'TopologyByExample.WeakProduct.Switch.separable_of_sigmaCompact (G := G)'
  - id: path-connected
    statement: '$G$ is path connected'
    lean: 'PathConnectedSpace G'
  - id: contractible
    statement: '$G$ is contractible'
    lean: 'ContractibleSpace G'
    implies: [path-connected]
lean:
  binders: '(I G : Type) [Infinite I] [TopologicalSpace G] [Group G] [IsTopologicalGroup G] [TopologicalSpace.MetrizableSpace G] [Nontrivial G] [PreconnectedSpace G] (L : Set I)'
  space: 'TopologyByExample.WeakProduct.Switch.Mixed G L'
  module: TopologyByExample.Spaces.WeakProductExamples
forms:
  subject: 'a mixed weak power'
references:
  - source: qagt-v35n1-p1-tkachuk
    locator: 'p. 9, definition before Theorem 4.8'
    note: 'For the weak product construction. Here the factor is the sum of a group and a singleton, and we vary the centre.'
---
## Definition

Let $G$ be a nontrivial connected metrizable topological group.
Form the topological sum $Z=G\sqcup\{\star\}$ by adjoining an
isolated point. Call a coordinate **active** at $x\in Z^I$ if
$x_i\in G$.

For an infinite set $I$ and $L\subseteq I$, choose the centre
$b\in Z^I$ with $b_i=1$ on $L$ and $b_i=\star$ elsewhere.
The **mixed weak power** is the [weak product](../../theorems/weak-products-normality.md)
$$
M(G,I,L)=\{x\in Z^I:S(x)=\{i:x_i\ne b_i\}\text{ is finite}\}
$$
with the subspace topology from $Z^I$.

## Description

The [connected components](results/components.md) are determined
by the active coordinates. The space is always an
[$H$-space](values/h-space.md). It is [bihomogeneous](results/symmetry.md)
precisely when $L$ is infinite, and
[admits a compatible group structure](results/group.md) precisely
when $|L|=|I|$. Thus if $\aleph_0\le |L|<|I|$, any two points
can be interchanged by a homeomorphism even though no topological
group has this underlying space.

Every mixed weak power is [paracompact](values/paracompact.md),
and every subspace is [meta-Lindelöf and a D-space](results/subspaces.md).
If $G$ is contractible, the space has the
[homotopy type of a weak power of a discrete pair](results/homotopy-type.md)
and all its [positive homotopy groups](results/homotopy-groups.md)
are trivial.
