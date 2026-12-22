---
property: abelian-homeomorphism-group
value: true
when: [reduced, no-repeated-integers-both-ways]
status: lean
lean: TopologyByExample.WordSum.abelianHomeomorphismGroup
---
By the [description of the homeomorphisms](../results/homeomorphisms.md), a homeomorphism consists
of a shift of the blocks given by $Z$ and of a translation of each block $\mathbb{Z}$. No block
given by $Z$ is $\mathbb{Z}$, so the translated blocks are not moved by the shift. Any two shifts
commute, any two families of translations commute, and a shift commutes with a family of
translations. $\blacksquare$
