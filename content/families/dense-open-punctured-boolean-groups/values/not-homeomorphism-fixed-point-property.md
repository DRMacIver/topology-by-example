---
property: homeomorphism-fixed-point-property
value: false
when: [two-points]
status: lean
lean: TopologyByExample.PeriodicBooleanGroup.PuncturedDenseOpen.not_homeomorphismFixedPointProperty
---
Let $p$ and $q$ be the two points of $X\setminus Y$. The translation $x\mapsto x+(q-p)$ of $X$ exchanges $p$ and $q$, since $x+x=0$ for all $x\in X$. So it maps $Y$ onto $Y$. Its restriction to $Y$ has no fixed point. It is a homeomorphism of the group topology, and hence [of the space](../results/homeomorphisms.md). $\blacksquare$
