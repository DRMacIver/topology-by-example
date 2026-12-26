---
name: Pinched cylinders
aliases: []
parameters: 'a Hausdorff space $X$ and a sequence $d$ in $X$'
conditions:
  - {id: dense, statement: '$d$ has dense range', lean: '(DenseRange d)'}
  - id: enumeration
    statement: '$d$ enumerates $X$'
    lean: '(Function.Surjective d)'
    implies: [dense, countable]
    implies_proof: 'by first | exact h_enumeration.denseRange | exact h_enumeration.countable'
  - {id: countable, statement: '$X$ is countable', lean: 'Countable X'}
  - {id: uncountable, statement: '$X$ is uncountable', lean: 'Uncountable X'}
  - {id: totally-separated, statement: '$X$ is totally separated', lean: 'TotallySeparatedSpace X', implies: [totally-disconnected]}
  - {id: totally-disconnected, statement: '$X$ is totally disconnected', lean: 'TotallyDisconnectedSpace X'}
  - {id: isolated-point, statement: '$X$ has an isolated point', lean: '(∃ x : X, IsOpen ({x} : Set X))'}
  - {id: no-isolated-points, statement: '$X$ has no isolated points', lean: 'PerfectSpace X'}
  - {id: nowhere-locally-compact, statement: '$X$ is nowhere locally compact', lean: 'TopologyByExample.NowhereLocallyCompactSpace X'}
  - id: zero-dimensional
    statement: '$X$ is zero-dimensional'
    lean: 'ZeroDimensionalSpace X'
    implies: [countable-dimensional]
    implies_proof: 'TopologyByExample.PolishSpaces.zeroDimensional_countableDimensional'
  - {id: countable-dimensional, statement: '$X$ is countable-dimensional', lean: 'TopologyByExample.CountableDimensionalSpace X'}
  - {id: first-countable, statement: '$X$ is first countable', lean: 'FirstCountableTopology X'}
  - {id: second-countable, statement: '$X$ is second countable', lean: 'SecondCountableTopology X', implies: [first-countable]}
  - {id: regular, statement: '$X$ is regular', lean: 'RegularSpace X'}
  - {id: normal, statement: '$X$ is normal', lean: 'NormalSpace X', implies: [regular]}
  - {id: countably-paracompact, statement: '$X$ is countably paracompact', lean: 'TopologyByExample.CountablyParacompactSpace X'}
  - {id: perfectly-normal, statement: '$X$ is perfectly normal', lean: 'PerfectlyNormalSpace X', implies: [normal]}
  - {id: not-perfectly-normal, statement: '$X$ is not perfectly normal', lean: '¬PerfectlyNormalSpace X'}
  - {id: locally-connected, statement: '$X$ is locally connected', lean: 'LocallyConnectedSpace X'}
  - {id: locally-path-connected, statement: '$X$ is locally path connected', lean: 'LocallyPathConnectedSpace X', implies: [locally-connected]}
  - {id: not-locally-connected, statement: '$X$ is not locally connected', lean: '¬LocallyConnectedSpace X'}
  - {id: compact, statement: '$X$ is compact', lean: 'CompactSpace X', implies: [weakly-locally-compact, sigma-compact]}
  - {id: weakly-locally-compact, statement: '$X$ is weakly locally compact', lean: 'WeaklyLocallyCompactSpace X'}
  - {id: not-weakly-locally-compact, statement: '$X$ is not weakly locally compact', lean: '¬WeaklyLocallyCompactSpace X'}
  - {id: sigma-compact, statement: '$X$ is $\sigma$-compact', lean: 'SigmaCompactSpace X'}
  - {id: not-sigma-compact, statement: '$X$ is not $\sigma$-compact', lean: '¬SigmaCompactSpace X'}
  - id: not-lindelof
    statement: '$X$ is not Lindelöf'
    lean: '¬LindelofSpace X'
    implies: [not-sigma-compact]
    implies_proof: 'fun _ ↦ h_not_lindelof inferInstance'
lean:
  binders: '(X : Type u) [TopologicalSpace X] [T2Space X] (d : ℕ → X)'
  space: TopologyByExample.PinchedCylinder.Space d
  module: TopologyByExample.Spaces.PinchedCylinders
forms:
  subject: a pinched cylinder
---
## Definition

Let $X$ be a Hausdorff space and $d=(d_n)_{n\in\mathbb N}$ a sequence in $X$, starting at $n=0$. In $X\times\mathbb R$ make the identifications
$$
(d_n,n)\sim(d_{n+1},n)\qquad(n\in\mathbb N).
$$
The **pinched cylinder** $P(d)$ is the resulting quotient with the quotient topology. Write $q$ for the quotient map and $[x,t]$ for $q(x,t)$. The *height* of $[x,t]$ is $t$. Call the vertical line $\{[x,t]:t\in\mathbb R\}$ *marked* if $x$ occurs in the sequence. We allow repetitions, so a pair to be identified may already be a single point.

## Description

Each marked line meets the next one. If $d$ has dense range, these lines give a [connected](values/connected.md), [separable](values/separable.md) space. If $d$ enumerates $X$, they give a [path connected](values/path-connected.md) space. When $X$ is totally separated, [the marked lines form one path component](results/path-components.md) and every unmarked line is a path component in its own right.

A dense sequence also gives [$\sigma$-connectedness](values/sigma-connected.md). Under this hypothesis, [a cut point exists exactly when the base has an isolated point](results/cut-points.md). For instance, the [cylinder over the rationals](../../spaces/pinched-cylinder-rationals/index.md) has no cut points, while the [cylinder over a discrete space](../../spaces/pinched-cylinder-discrete/index.md) has one.

[Changes of height](results/change-of-height.md) give [uncountably many homeomorphisms](values/countable-homeomorphism-group.md), including [two that do not commute](values/abelian-homeomorphism-group.md).

The [projection is closed](results/closed-projection.md) and has [finite fibres](results/finite-fibres.md). This allows [weak local compactness](values/weakly-locally-compact.md) and [first countability](values/first-countable.md) to pass to the quotient. The [levels of negative height](results/open-part.md) retain the product topology. In particular the [level at $-1$](results/levels.md) is a closed copy of $X$.

The pinched cylinder is [normal exactly when $X$ is normal and countably paracompact](results/normality.md). In that case, [pinching preserves every upper bound on the covering dimension of the product](results/covering-dimension.md). The [example over an initial part of the Franklin–Rajagopalan space](../../spaces/pinched-cylinder-initial-tower/index.md) is connected, separable, normal and weakly locally compact. It is neither perfectly normal nor $\sigma$-compact.
