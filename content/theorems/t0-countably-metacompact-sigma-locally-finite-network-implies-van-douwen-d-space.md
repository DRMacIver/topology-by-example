---
name: Countably metacompact T₀ spaces with σ-locally finite networks are D-spaces
kind: implication
hypotheses: [t0, countably-metacompact, sigma-locally-finite-network]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_network_countablyMetacompact
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[T₀](../properties/t0.md) space with a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Intersecting the members of the network with $Z$, the subspace of closed
points, gives a network there. Each locally finite layer remains locally
finite in $Z$. The space $Z$ is T₁, so it is a
[D-space](t1-sigma-locally-finite-network-implies-van-douwen-d-space.md).

For each point $x$, let $K=\overline{\{x\}}$. Every countable open
cover of $K$ extends to one of $X$ by adding the complement of $K$ to
each open representative. In a point-finite open refinement, every
member meeting $K$ contains $x$. Thus $K$ is countably compact.
The restricted network on $K$ is therefore
[countable](countably-compact-sigma-locally-finite-network-implies-countable-network.md),
so $K$ is [Lindelöf](countable-network-implies-hereditarily-lindelof.md)
and hence [compact](lindelof-countably-compact-implies-compact.md).
Since $K$ is a nonempty compact T₀ space, it contains a
[closed point](compact-t0-nonempty-implies-has-closed-point.md)
which is closed in $X$ as well.

Thus a closed discrete kernel in $Z$ for the restricted neighbourhood
assignment [remains closed discrete and covers the whole space by its
assigned sets](menger-closed-specializations.md). $\blacksquare$
