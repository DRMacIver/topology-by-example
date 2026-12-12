---
property: countable-dimensional
value: false
when: [uncountable]
status: lean
lean: TopologyByExample.CocountableTopology.not_countableDimensional
---
Every zero-dimensional subspace $A$ is Hausdorff since $X$ is T₁.
If $A$ contains two distinct points, take open sets $U,V$ in $X$ whose
traces on $A$ separate them. Then $A$ lies in the union of the two
countable sets $X\setminus U$ and $X\setminus V$. Thus every such $A$
is countable, and countably many of them cannot cover $X$. $\blacksquare$
