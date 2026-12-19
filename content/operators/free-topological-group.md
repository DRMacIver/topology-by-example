---
name: Free topological group
arity: 1
lean: "TopologyByExample.FreeTopGroup {arg1}"
notation: 'F({arg1})'
phrase: "the free topological group on {arg1}"
---
## Definition

The **free topological group** $F(X)$ on a space $X$ is the abstract
free group on the points of $X$, with the finest group topology for
which the generator map $\iota\colon X\to F(X)$ is continuous.
Its elements are reduced words in the letters $\iota(x)$ and
$\iota(x)^{-1}$, including the empty word.

Every continuous map $X\to G$ to a topological group extends uniquely
to a continuous homomorphism $F(X)\to G$. The algebraic extension is
unique by freeness. Its continuity follows because adjoining the
inverse images of open subsets of $G$ to the topology gives a group
topology still making $\iota$ continuous.

## Notes

For [Tychonoff](../properties/tychonoff-space.md) spaces,
[Markov’s theorem](../theorems/markov-free-topological-group.md)
makes $\iota$ a closed embedding into a Hausdorff group.

On a completely regular space,
[Lindelöfness of the free group](../theorems/free-groups-and-pointwise-tightness.md)
is equivalent both to Lindelöfness of the
[free abelian topological group](free-abelian-topological-group.md)
and to countable tightness of the real
[pointwise function space](pointwise-function-space.md).

For Tychonoff $X$, $F(X)$ has a
[countable network](../theorems/free-topological-group-countable-network.md)
exactly when $X$ does, and the same holds for
[separability](../theorems/free-topological-group-separable.md).
As soon as $X$ has a nonisolated point, $F(X)$ is
[meagre](../theorems/free-topological-group-baire.md),
[has no countable local base](../theorems/free-topological-group-first-countable.md)
and [has no compact neighbourhood](../theorems/free-topological-group-locally-compact.md).
