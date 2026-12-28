---
name: Counting clopen sets through a Boolean cube
kind: implication
hypotheses: [pseudocompact, countable-network]
conclusion: countably-many-clopen-sets
status: lean
lean: TopologyByExample.CountableNetwork.countablyManyClopenSets
---
## Statement

Every [pseudocompact](../properties/pseudocompact.md) space with a
[countable network](../properties/countable-network.md) has
[countably many clopen sets](../properties/countably-many-clopen-sets.md).

## Proof

Let $\mathcal C$ be the family of clopen sets of $X$. The map
$X\to\{0,1\}^{\mathcal C}$ recording membership in each clopen
set is continuous. Its image $Y$ is pseudocompact and has a
countable network, since the images of the members of a network
form a network for the image.

As a subspace of the cube, $Y$ is completely regular Hausdorff.
It is therefore
[feebly compact](completely-regular-pseudocompact-implies-feebly-compact.md).
The countable network makes it
[Lindelöf](countable-network-implies-hereditarily-lindelof.md),
so it is [quasi-H-closed](lindelof-feebly-compact-implies-quasi-h-closed.md)
and hence [compact](regular-quasi-h-closed-implies-compact.md).
Now $Y$ is [second countable](compact-hausdorff-countable-network-second-countable.md).
Every clopen subset of $Y$ is compact, so it is a finite union of
members of a fixed countable base. There are only countably many
such unions. Every member of $\mathcal C$ is the preimage of one
of these clopen sets, obtained by requiring a single coordinate
to be $1$. $\blacksquare$
