---
property: nontrivial-point-stabilizers
value: false
when: [reduced, one-translation]
status: lean
lean: TopologyByExample.WordSum.exists_trivial_stabiliser
---
We find a point fixed by no homeomorphism except the identity, using the [description of the
homeomorphisms](../results/homeomorphisms.md).

If $Z$ is empty, exactly one block is $\mathbb{Z}$. Every homeomorphism maps each block to itself,
and is the identity on the others. If it fixes a point of the block $\mathbb{Z}$, it is the
identity there too.

If $Z$ is nonempty, no block is $\mathbb{Z}$. A homeomorphism that fixes a point in a block given
by $Z$ shifts these blocks by $0$. It therefore maps each block to itself and is the identity on
it. $\blacksquare$
