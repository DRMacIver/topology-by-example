---
property: homeomorphism-fixed-point-property
value: true
when: [one-point]
status: lean
lean: TopologyByExample.PeriodicBooleanGroup.PuncturedDenseOpen.homeomorphismFixedPointProperty
---
Let $F=\{d\}$ and $p=(d,0)$, so that $Y=X\setminus\{p\}$. Let $e$ be a homeomorphism of the space. It is [a homeomorphism of the group topology](../results/homeomorphisms.md). By Step 8 in the proof of the result on [displacements](../results/finite-displacements.md) it extends to a homeomorphism $\bar e$ of $X$, and
$\bar e(x)-x$ is locally constant. We have $\bar e(p)=p$, since $\bar e$ maps $Y$ onto $Y$. So $\bar e(x)=x$ for all $x$ in a neighbourhood of $p$. This neighbourhood contains points of $Y$, since $Y$ is dense in $X$ by (E) in the [definition](../index.md). $\blacksquare$
