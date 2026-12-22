---
name: The fundamental group is the group of countably supported permutations
status: lean
lean: TopologyByExample.PermutationLabels.fundamentalGroup
order: 1
---
## Statement

For each $x$ in the [permutation label space](../index.md),
$\pi_1(X,x)$ is isomorphic to $G$.

## Proof

Fix $e$ above $x$ in the [contractible covering space](../aspherical.md).
Each loop lifts from $e$ to a path ending at $ge$ for a unique $g\in G$.
The endpoint is invariant under based homotopies. Lifts of successively
traversed loops concatenate after translating the second lift by the
first endpoint's group element. This gives the group law on endpoints,
up to passage to the opposite group, which is isomorphic to $G$ by
inversion.

Every endpoint occurs since $E$ is path connected. A loop whose lift
closes at $e$ is nullhomotopic since that lift contracts in $E$.
$\blacksquare$
