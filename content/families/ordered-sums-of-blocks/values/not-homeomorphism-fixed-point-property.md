---
property: homeomorphism-fixed-point-property
value: false
when: [no-fixed-point]
status: lean
lean: TopologyByExample.WordSum.not_homeomorphismFixedPointProperty
---
Shift the blocks given by $Z$ by one copy of $Z$, and translate every block equal to $\mathbb{Z}$
by $1$. This is a homeomorphism, by the result on [translations](../results/translations.md). It
fixes no point of a block given by $Z$, because it moves these blocks. All other blocks are equal
to $\mathbb{Z}$, and it fixes none of their points. $\blacksquare$
