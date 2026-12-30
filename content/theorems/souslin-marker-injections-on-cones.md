---
name: Continuous injections between trees with marker coordinates
kind: general
concerns: {properties: [second-countable, connected]}
status: lean
lean: TopologyByExample.ProjectiveTree.Data.map_cones
---
## Statement

Take two spaces obtained by the [marker construction](souslin-colours-realization.md)
with arbitrary colour spaces. Suppose the source colours are
[connected](../properties/connected.md) and [second-countable](../properties/second-countable.md).
For every continuous injection $f$ between the two spaces and
every target level $\alpha$, there is a source level $\beta$ such
that $f$ maps each cone based at or above $\beta$ into some
cone based at level $\alpha$.

## Proof

The target nodes below $\alpha$ form a countable set, so their
preimages have bounded height. For all nodes above that bound
the first $\alpha$ bits of the image are actual tree letters.

The map into $2^\alpha$ given by these bits is continuous.
Since $\alpha$ is countable, the
[continuous factorization theorem](souslin-colours-factor.md)
shows that on every sufficiently high cone it is induced by a
continuous map of the colour space. Such a map must be constant,
since the colours are connected and the binary cube is totally
disconnected. Above both bounds, all images from the same cone
therefore have the same predecessor at level $\alpha$. $\blacksquare$
