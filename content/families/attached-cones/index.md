---
name: Cones with attached lines
parameters: 'a regular Hausdorff space $X$'
conditions:
  - {id: nonempty, statement: '$X$ is nonempty', lean: 'Nonempty X'}
  - {id: small, statement: '$|X|\le\mathfrak c$', lean: 'Cardinal.mk X ≤ Cardinal.continuum'}
  - {id: sequential, statement: '$X$ is sequential', lean: 'SequentialSpace X'}
  - id: first-countable
    statement: '$X$ is first countable'
    lean: 'FirstCountableTopology X'
    implies: [sequential]
  - {id: paracompact, statement: '$X$ is paracompact', lean: 'ParacompactSpace X'}
  - {id: not-paracompact, statement: '$X$ is not paracompact', lean: '¬ParacompactSpace X'}
  - id: lindelof
    statement: '$X$ is Lindelöf'
    lean: 'LindelofSpace X'
    implies: [paracompact]
    implies_proof: 'TopologyByExample.paracompactSpace_of_regularSpace_of_lindelofSpace'
  - {id: normal, statement: '$X$ is normal', lean: 'NormalSpace X'}
  - {id: countably-paracompact, statement: '$X$ is countably paracompact', lean: 'TopologyByExample.CountablyParacompactSpace X'}
  - {id: perfectly-normal, statement: '$X$ is perfectly normal', lean: 'PerfectlyNormalSpace X'}
  - {id: not-perfectly-normal, statement: '$X$ is not perfectly normal', lean: '¬PerfectlyNormalSpace X'}
  - {id: no-gdelta, statement: 'some singleton of $X$ is not a $G_\delta$', lean: '¬∀ x : X, IsGδ ({x} : Set X)'}
  - {id: d-space, statement: '$X$ is a D-space', lean: '(TopologyByExample.VanDouwenDSpace X)'}
  - {id: non-d, statement: '$X$ is not a D-space', lean: '¬TopologyByExample.VanDouwenDSpace X'}
  - {id: locally-connected, statement: '$X$ is locally connected', lean: 'LocallyConnectedSpace X'}
  - {id: not-locally-connected, statement: '$X$ is not locally connected', lean: '¬LocallyConnectedSpace X'}
  - id: locally-path-connected
    statement: '$X$ is locally path connected'
    lean: 'LocallyPathConnectedSpace X'
    implies: [locally-connected]
  - id: metrizable
    statement: '$X$ is metrizable'
    lean: 'TopologicalSpace.MetrizableSpace X'
    implies: [first-countable, perfectly-normal]
  - id: second-countable
    statement: '$X$ is second countable'
    lean: 'SecondCountableTopology X'
    implies: [small, lindelof, metrizable, d-space]
    implies_proof: 'by first | exact TopologyByExample.cardinal_mk_le_continuum_of_secondCountable_t0 | exact TopologyByExample.AttachedCone.d_of_secondCountable | infer_instance'
lean:
  binders: '(X : Type) [TopologicalSpace X] [T2Space X] [RegularSpace X]'
  space: TopologyByExample.AttachedCone.Space X
  module: TopologyByExample.Spaces.AttachedConeExamples
references:
  - source: gruenhage-2011-d-spaces
    locator: '§6 and §7, Theorem 7.1'
    note: 'The compact-factor theorem for D-spaces and the associated mapping results.'
forms:
  subject: a cone with attached lines
---
## Definition

Let $X$ be a regular Hausdorff space and take its
[uniform-height cone](../../operators/uniform-cone.md) $C_u(X)$. Away
from its apex this is $X\times(0,1]$. At the apex the neighbourhoods
contain all points of height less than some fixed positive number.

Attach a [real line](../../operators/attached-lines.md) at every point
of the cone, including the apex. Write $A(X)=L(C_u(X))$. Its points
are pairs $(p,t)$ with $p\in C_u(X)$ and $t\in\mathbb R$. An open
set has open trace on the zero section $C_u(X)\times\{0\}$ and on
every line $\{p\}\times\mathbb R$. These are the only requirements.
Thus intervals around the origins may be shortened independently.

## Description

Every point of $A(X)$ is a [cut point](values/cut-points.md). The space
is [contractible](values/contractible.md) and [Baire](values/baire.md).
The contraction fixes the zero of the apex line, giving a
[homotopy unit](values/h-space.md) for constant multiplication.
A [closed copy](results/base.md) of $X$ lies in the zero section.
The construction preserves and reflects both
[paracompactness](results/paracompactness.md) and the
[D-space property](results/d-space.md). Starting with
[ranked supports](../../spaces/attached-cone-ranked/index.md) gives a
paracompact cut-point space which is not a D-space.

For nonempty $X$, the [cardinality](results/cardinality.md) and
[density](results/density.md) of $A(X)$ are both
$\max(|X|,\mathfrak c)$. The [weight exceeds the continuum](values/large-weight.md)
even for nonempty countable $X$. Every point has a
[countable local π-base](values/countable-pi-character.md). If $X$ is
nonempty, $A(X)$ [fails to be Fréchet–Urysohn](values/not-frechet.md).
It is [sequential](results/sequentiality.md) precisely when $X$ is.
Independently reflecting the lines gives $2^{|A(X)|}$
[homeomorphisms](results/homeomorphisms.md) for nonempty $X$.
