---
name: Pointwise function groups on the ranked ideal space
aliases: ['The ranked function groups', '$C_p(X,G)$ on the ranked ideal space']
parameters: 'a nontrivial separable metrizable topological group $G$'
conditions:
  - {id: zero, statement: '$G$ has a clopen base', lean: 'ZeroDimensionalSpace G'}
  - {id: moves, statement: '$G$ admits a nonconstant path', lean: '¬ TopologyByExample.TotallyPathDisconnectedSpace G'}
  - id: path
    statement: '$G$ is path connected'
    lean: 'PathConnectedSpace G'
    implies: [moves]
    implies_proof: 'by have := h_path; exact TopologyByExample.IdealPoint.Ranked.has_path G'
  - {id: local, statement: '$G$ is locally path connected', lean: 'LocallyPathConnectedSpace G'}
  - {id: disconnected, statement: '$G$ is disconnected', lean: '¬ PreconnectedSpace G'}
  - id: vector
    statement: '$G$ admits a compatible real topological vector space structure'
    lean: 'TopologyByExample.RealVectorTopologySpace G'
    implies: [path, local]
    implies_proof: 'by have := h_vector; first | exact TopologyByExample.IdealPoint.Ranked.vector_path G | exact TopologyByExample.IdealPoint.Ranked.vector_local G'
lean:
  binders: '(G : Type) [TopologicalSpace G] [AddGroup G] [IsTopologicalAddGroup G] [TopologicalSpace.MetrizableSpace G] [SecondCountableTopology G] [Nontrivial G]'
  space: 'TopologyByExample.IdealPoint.Ranked.Cp G'
  module: TopologyByExample.Spaces.IdealPointFunctionStudy
forms:
  subject: 'a pointwise function group on the ranked ideal space'
references:
  - source: tsaban-2026-d-space-v4
    locator: 'Sections 3–5, especially Theorem 4.1'
    note: 'The ranked support ideal used for the domain comes from the labelled version of the construction.'
---
## Definition

Let $X=D\cup\{p\}$ be the
[one-point space of the ranked support ideal](../../spaces/ranked-ideal-point/index.md).
The isolated points are the admitted labels $D$. A neighbourhood of $p$
may omit any set belonging to the [ideal](../../spaces/ranked-ideal/index.md).

For a nontrivial separable metrizable topological group $G$ let
$C_p(X,G)$ be the group of continuous functions from $X$ to $G$,
with the subspace topology inherited from $G^X$. Equivalently, a
function $f$ belongs to the group if for every neighbourhood $V$ of
$f(p)$ the set of labels $d$ with $f(d)\notin V$ belongs to the ideal.

## Description

In the [real-valued case](../../spaces/ranked-cp-real/index.md)
this gives a normal space with
[Lindelöf countable powers](values/powerfully-lindelof.md)
that [fails the D property](values/not-van-douwen-d-space.md).
Every neighbourhood assignment still has a
[closed second countable kernel](results/kernel.md).
The ideal plays two roles here. Its Lindelöfness lets one
[reduce a cover to countably many coordinates](results/lindelof-test.md),
while its [closed copy](results/binary.md) inside the function
space obstructs the D property.

The same covering arguments apply to all the targets. The paths
depend on the target. For example, for the
[circle](../../spaces/ranked-cp-circle/index.md)
the function space is locally path connected and its
[fundamental group](results/winding.md) consists of integer
tuples with at most countable support.
