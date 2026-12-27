---
name: 'Homogeneous $\Sigma$-products'
parameters: 'a $T_1$ space $X$ with at least two points and an uncountable set $I$'
conditions:
  - {id: hausdorff, statement: '$X$ is Hausdorff', lean: T2Space X}
  - {id: completely-regular, statement: '$X$ is completely regular', lean: CompletelyRegularSpace X}
  - {id: metrizable, statement: '$X$ is metrizable', lean: TopologicalSpace.MetrizableSpace X, implies: [hausdorff, completely-regular]}
  - {id: separable, statement: '$X$ is separable', lean: TopologicalSpace.SeparableSpace X}
  - {id: second-countable, statement: '$X$ is second countable', lean: SecondCountableTopology X, implies: [separable]}
  - {id: game, statement: '$X$ is a $W$-space', lean: TopologyByExample.WSpace X}
  - {id: compact, statement: '$X$ is compact', lean: CompactSpace X}
  - {id: sequentially-compact, statement: '$X$ is sequentially compact', lean: SeqCompactSpace X}
  - {id: not-sequentially-compact, statement: '$X$ is not sequentially compact', lean: '¬ SeqCompactSpace X'}
  - {id: not-pseudocompact, statement: '$X$ is not pseudocompact', lean: '¬ TopologyByExample.PseudocompactSpace X'}
  - {id: contains-beta, statement: '$X$ contains a copy of $\beta\mathbb N$', lean: TopologyByExample.ContainsBetaNat X}
  - {id: connected, statement: '$X$ is connected', lean: PreconnectedSpace X}
  - {id: path-connected, statement: '$X$ is path connected', lean: TopologyByExample.PathPreconnectedSpace X}
  - {id: pathless, statement: '$X$ is totally path disconnected', lean: TopologyByExample.TotallyPathDisconnectedSpace X}
  - {id: totally-disconnected, statement: '$X$ is totally disconnected', lean: TotallyDisconnectedSpace X}
  - {id: not-locally-connected, statement: '$X$ is not locally connected', lean: '¬ LocallyConnectedSpace X'}
  - id: pointed
    statement: '$X$ admits a pointed contraction to each point'
    lean: '(TopologyByExample.HomogeneousSigma.Pointed X)'
    implies: [path-connected]
    implies_proof: TopologyByExample.HomogeneousSigma.paths_of_pointed h_pointed
  - {id: not-pointed, statement: '$X$ lacks a pointed contraction to some point', lean: '¬ TopologyByExample.HomogeneousSigma.Pointed X'}
  - id: weak
    statement: '$X$ is weakly contractible'
    lean: '(TopologyByExample.LocalHomotopy.WeakContractible X)'
    implies: [path-connected]
    implies_proof: TopologyByExample.HomogeneousSigma.paths_of_weak h_weak
  - {id: power-fixed, statement: '$X^{\mathbb N}$ has the fixed-point property', lean: 'TopologyByExample.FixedPointProperty (ℕ → X)'}
  - {id: continuum, statement: 'the maximum of $|X|$ and $|I|$ is $\mathfrak c$', lean: 'max (Cardinal.mk X) (Cardinal.mk I) = Cardinal.continuum'}
  - {id: power-size, statement: 'the maximum of $|X|$ and $|I|$ is $2^{\mathfrak c}$', lean: 'max (Cardinal.mk X) (Cardinal.mk I) = 2 ^ Cardinal.continuum'}
lean:
  binders: '(X I : Type) [TopologicalSpace X] [T1Space X] [Nontrivial X] [Uncountable I]'
  space: 'TopologyByExample.HomogeneousSigma.Space X I'
  module: TopologyByExample.Spaces.HomogeneousSigmaExamples
forms:
  subject: 'a homogeneous $\Sigma$-product'
references:
  - source: uspenskii-1983-homogeneous
    locator: 'Publisher''s abstract'
    note: 'The homogeneous factor theorem.'
  - source: bonanzinga-carlson-giacopello-maesano-2026
    locator: 'arXiv version 1, p. 11, paragraph before Lemma 4.10'
    note: 'The equal-fibre construction attributed there to Uspenskiĭ. The countable support restriction here gives a subspace of that construction when the index set is at least as large as the factor.'
---
## Definition

Let $X$ be a $T_1$ space with at least two points and let $I$ be
uncountable. Index the coordinates of a power of $X$ by $A=X\times I$
and take the first projection $b(a,i)=a$ as its base point.
Write $\operatorname{supp}_b(u)=\{j\in A:u(j)\ne b(j)\}$.
The **homogeneous $\Sigma$-product** is the subspace
$$
S(X,I)=\{u\in X^A:\operatorname{supp}_b(u)\text{ is countable}\}.
$$
A basic neighbourhood restricts finitely many coordinates to open
sets in $X$. For $C\subseteq A$ the *sector* on $C$ consists of the
tuples supported in $C$.

## Description

Each value occurs on [exactly $|I|$ coordinates](results/fibres.md)
of every tuple. Matching equal values by a permutation of coordinates
makes $S(X,I)$ [homogeneous](values/homogeneous.md) without any
homogeneity assumption on $X$. The space also
[absorbs $X$ as a factor](results/absorption.md).

A [countable sector](results/sectors.md) is a closed copy of a
countable power of $X$. For separable $X$, every continuous self-map
preserves [some such sector](results/invariance.md). Consequently
the [fixed-point property](results/fixed-points.md) is decided by
$X^{\mathbb N}$. Taking the
[complete Erdős dispersion space](../../spaces/homogeneous-sigma-erdos/index.md)
gives a homogeneous space with this property and an unbounded
continuous real function.

The [compactness tests](results/compactness.md) carry
$\omega$-boundedness and sequential compactness in both directions.
For the [comb](../../spaces/homogeneous-sigma-comb/index.md), both
hold and the product is weakly contractible. It fails even
[semilocal contractibility](results/contractions.md) because a
contraction near the base tuple would induce a contraction of the
comb fixing any prescribed target.
