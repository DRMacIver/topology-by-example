---
property: nontrivial-point-stabilizers
value: true
when: [two-translations]
status: lean
lean: TopologyByExample.WordSum.nontrivial_stabilisers
---
Let $x\in X$. If $Z$ is empty, two blocks are equal to $\mathbb{Z}$, and one of them does not
contain $x$. Translating it by $1$ is a homeomorphism that fixes $x$ and is not the identity.

If $Z$ is nonempty, some block $I$ equal to $\mathbb{Z}$ is a letter of $A$ or $B$. If $x\notin I$,
translate $I$ by $1$. If $x\in I$, shift the blocks given by $Z$ by one copy of $Z$. This fixes
$x$. All these maps are among the [translations](../results/translations.md). $\blacksquare$
