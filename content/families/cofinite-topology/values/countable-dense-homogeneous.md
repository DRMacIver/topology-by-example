---
property: countable-dense-homogeneous
value: true
when: [uncountable]
status: lean
lean: TopologyByExample.CofiniteTopology.countableDenseHomogeneousSpace
---
Let $X$ be uncountable and let $A,B$ be countable dense subsets. Both are infinite since finite sets are closed. Choose a bijection from $A$ to $B$ and another from $X \setminus A$ to $X \setminus B$, since both complements have cardinality $|X|$. Together they give a homeomorphism carrying $A$ onto $B$, as a permutation and its inverse preserve finite complements. $\blacksquare$
