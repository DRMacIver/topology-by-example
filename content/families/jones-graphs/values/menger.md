---
property: menger
value: false
status: lean
lean: TopologyByExample.JonesGraph.Example.not_menger
lean_proof: 'TopologyByExample.JonesGraph.Example.not_menger A'
---
A [closed horizontal section](../results/level-embedding.md) is a
[Bernstein set](../results/levels.md), hence
[fails the Menger property](../../bernstein-colors/values/menger.md).
A closed subspace of a Menger space is Menger. Indeed, extend each
member of each cover to an open set in the larger space, add the
complement of the closed subspace to each extension, and restrict
the finite selections back to the subspace. $\blacksquare$
