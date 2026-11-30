---
property: separable
value: false
when: [no-top, countable-bounded]
status: lean
lean: TopologyByExample.ClosedRayTopologies.not_separableSpace
---
Let $D \subseteq X$ be countable. It has an upper bound $b$, and since $X$ has no greatest element
there is $c > b$. The closed ray $[c, \to)$ is open and nonempty, and it misses $D$, since every
point of $D$ is at most $b$. So $D$ is not dense. $\blacksquare$
