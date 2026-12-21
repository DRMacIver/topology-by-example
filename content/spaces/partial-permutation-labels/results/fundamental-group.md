---
name: The fundamental group of the space of partial permutation labels
status: lean
lean: TopologyByExample.PartialPermutationLabels.fundamentalGroup
order: 1
---
## Statement

For every $x\in X$, the fundamental group $\pi_1(X,x)$ is isomorphic
to the label group $G$.

## Proof

Fix a lift of $x$ in the [contractible covering space](../aspherical.md).
The lift of each loop from this point ends at a unique translate
of it. Homotopies preserve that translate, and following one loop by
another composes the translations, up to reversing the order according
to the convention for concatenation. Inversion identifies the opposite
group with $G$. Every translate occurs because the cover is path
connected. A loop lifting to a loop contracts by projecting a contraction
upstairs. $\blacksquare$
