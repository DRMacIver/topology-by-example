---
property: ultraparacompact
value: true
when: [finitary]
status: lean
lean: TopologyByExample.PointwisePerm.Data.finitary_ultraparacompact
lean_proof: 'TopologyByExample.PointwisePerm.Data.finitary_ultraparacompact d h_finitary'
---
Take an open cover. Start with the whole group, and stop refining
a cylinder once it lies in a cover member. In every remaining
cylinder $C$ take a [representative](../results/approximation.md)
whose support is contained in that of every point of $C$.
Choose a cylinder at this representative inside a cover member,
and partition $C$ by the values at its finitely many inputs.

Fix $g$. Every representative along its branch is supported
inside the finite support of $g$. Only finitely many permutations
are possible. At each split the child containing the representative
lies in its chosen cover member and stops. Thus no representative
can recur on a branch that continues, so every branch through a
point stops. The terminal cylinders give the required partition. $\blacksquare$
