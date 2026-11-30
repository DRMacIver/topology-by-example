---
property: separable
value: false
when: [no-top, countable-bounded]
status: lean
lean: TopologyByExample.RightOrderTopologies.not_separableSpace
---
Let $D \subseteq X$ be countable. It has an upper bound $b$, and since $X$ has no greatest element
there is $b' > b$. The open ray $(b, \to)$ is nonempty, as it contains $b'$, and it misses $D$. So
$D$ is not dense. $\blacksquare$
