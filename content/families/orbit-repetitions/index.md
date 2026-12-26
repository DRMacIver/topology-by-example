---
name: Orbit repetition spaces
parameters: 'a space $X$ with at least two points and at most countably many homeomorphism orbits'
conditions:
  - id: t1
    statement: '$X$ is $T_1$'
    lean: 'T1Space X'
  - id: hausdorff
    statement: '$X$ is Hausdorff'
    lean: 'T2Space X'
    implies: [t1]
  - id: compact
    statement: '$X$ is compact'
    lean: 'CompactSpace X'
  - id: metrizable
    statement: '$X$ is metrizable'
    lean: 'TopologicalSpace.MetrizableSpace X'
    implies: [hausdorff]
  - id: second-countable
    statement: '$X$ is second countable'
    lean: 'SecondCountableTopology X'
    implies: [separable]
  - id: separable
    statement: '$X$ is separable'
    lean: 'TopologicalSpace.SeparableSpace X'
  - id: nonseparable
    statement: '$X$ is nonseparable'
    lean: '¬ TopologicalSpace.SeparableSpace X'
  - id: not-tight
    statement: '$X$ lacks countable tightness'
    lean: '¬ TopologyByExample.CountablyTightSpace X'
  - id: power-ccc
    statement: '$X^{\mathbb N}$ satisfies the countable chain condition'
    lean: '(TopologyByExample.OrbitRepetition.PowerCCC X)'
  - id: contractible
    statement: '$X$ is contractible'
    lean: 'ContractibleSpace X'
  - id: not-locally-connected
    statement: '$X$ is not locally connected'
    lean: '¬ LocallyConnectedSpace X'
  - id: disconnected
    statement: '$X$ is disconnected'
    lean: '¬ PreconnectedSpace X'
  - id: not-totally-disconnected
    statement: '$X$ has a connected subset with more than one point'
    lean: '¬ TotallyDisconnectedSpace X'
  - id: nonhomogeneous
    statement: '$X$ has at least two homeomorphism orbits'
    lean: '¬ TopologyByExample.HomogeneousSpace X'
  - id: open-orbits
    statement: 'every orbit in $X$ is open'
    lean: 'TopologyByExample.OpenOrbitsSpace X'
  - id: meagre-orbit
    statement: 'some orbit in $X$ is meagre'
    lean: '(TopologyByExample.OrbitRepetition.HasMeagreOrbit X)'
  - id: fsigma-orbits
    statement: 'every orbit in $X$ is $F_\sigma$'
    lean: '(TopologyByExample.OrbitRepetition.FsigmaOrbits X)'
  - id: small
    statement: '$|X|\le\mathfrak c$'
    lean: '#X ≤ 𝔠'
  - id: two-to-c
    statement: '$|X|=2^{\mathfrak c}$'
    lean: '#X = 2 ^ 𝔠'
  - id: large
    statement: '$|X|>2^{\mathfrak c}$'
    lean: '2 ^ 𝔠 < #X'
lean:
  binders: '(X : Type) [TopologicalSpace X] [Nontrivial X] [Countable (TopologyByExample.OrbitRepetition.Orbit X)]'
  space: TopologyByExample.OrbitRepetition.Space X
  module: TopologyByExample.Spaces.OrbitRepetitionExamples
references:
  - source: banic-erceg-kennedy-mouron-nall-2025-cantor-fan
    locator: 'arXiv version 2, Definition 2.6 on p. 4, Definition 3.34 and Observation 3.35 on p. 17'
    note: 'The Cantor fan is presented as a cone with the top level collapsed. Here the heights run in the opposite direction. Larger binary cubes and the repetition construction are variations.'
forms:
  subject: an orbit repetition space
---
## Definition

Let $X$ have at least two points and at most countably many orbits under
its homeomorphism group. The **orbit repetition space** is the subspace
$$
 R(X)=\{x\in X^{\mathbb N}:\{i:x_i\in Q\}\text{ is infinite for every orbit }Q\}
$$
of the countable product. Write $p_i(x)=x_i$.

For an infinite set $J$ let $F_J$ be the cone on the binary cube
$\{0,1\}^J$. Use the following subspace of $[0,1]\times\mathbb R^J$,
where the binary coordinates take the real values zero and one.
$$
 F_J=\{(t,tb):0\le t\le 1,\ b\in\{0,1\}^J\}.
$$
Call $t$ the height and the point of height zero the apex.
The case $J=\mathbb N$ is the **Cantor fan**.

## Description

The space $R(X)$ is [homogeneous](values/homogeneous.md), even when
$X$ has a point fixed by every homeomorphism. It is
[dense in the product](results/density.md) and contains
[a retract homeomorphic to that product](results/retract.md).
Two maps into $R(X)$ are [homotopic exactly when their coordinates are](results/homotopy.md).

In particular $R(X)$ is [semilocally contractible precisely when $X$ is contractible](results/contractions.md).
Then $R(X)$ itself is contractible. For the [cones $F_J$](results/cones.md)
this gives [homogeneous contractible spaces without local connectedness](results/fan-repetitions.md).
Their [separability](results/fan-separability.md) depends on the size of $J$.

If $X$ has several orbits, a [shift moves every point](values/fixed-point-free.md)
and for $T_1$ factors the [Menger property fails](values/not-menger.md).
For compact metrizable $X$ there is a [category dichotomy](results/dichotomy.md).
Open orbits give a Polish repetition space and a nonopen orbit makes it meagre.
