---
name: The tips form a closed copy of the countable ordinals
status: lean
lean: TopologyByExample.OrdinalTree.tip_closed
order: 1
---
## Statement

The map $E:\omega_1\to X$ in the [definition](../index.md)
is a closed embedding. Each ray is a closed embedding as well.

## Proof

The tip map is continuous and injective. The image of a closed set
of ordinals is closed, since its preimage under $E$ is the given
set and its preimage on each ray is empty or the singleton $\{1\}$.

For a closed subset of a ray, the preimage on the tips is again
empty or a singleton. Its preimage on another ray is the same closed
set cut down to the common initial segment of the two rays. This
segment ends at the splitting height of the first differing digit
if the rays are distinct. $\blacksquare$
