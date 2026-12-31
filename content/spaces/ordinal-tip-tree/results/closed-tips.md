---
name: 'The tips form a closed copy of $\omega_1$ and the rays are closed arcs'
status: lean
lean: TopologyByExample.OrdinalTipTree.closed_copies
order: 1
---
## Statement

In the [binary tree with ordinal tips](../index.md), the map $E$ sending
$\alpha<\omega_1$ to the tip of the ray $R_\alpha$ is a closed embedding of
[$\omega_1$](../../omega-one/index.md) with its order topology. Each ray
$R_\alpha:[0,1]\to X$ is a closed embedding as well.

## Proof

The tip map is continuous and injective. The image of a closed set
of ordinals is closed, since its preimage under $E$ is the given
set and its preimage on each ray is empty or the singleton $\{1\}$.

For a closed subset of a ray, the preimage on the tips is again
empty or a singleton. Its preimage on another ray is the same closed
set cut down to the common initial segment of the two rays. This
segment ends at the splitting height of the first differing digit
if the rays are distinct. $\blacksquare$
