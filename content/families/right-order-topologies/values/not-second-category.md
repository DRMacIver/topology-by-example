---
property: second-category
value: false
when: [no-top, countable-cofinal]
status: lean
lean: TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ
---
Let $C \subseteq X$ be countable and cofinal. Then $C$ has no upper bound: if $b$ were one, there
would be $b' > b$, since $X$ has no greatest element, and some $c \in C$ with $b' \le c$, so
$c > b$. So $X$ is meagre in itself by the
[characterisation of meagre right order topologies](../results/second-category-iff.md).
Concretely, $X$ is the union of the closed rays $(\leftarrow, c]$, $c \in C$, each of which is
nowhere dense. $\blacksquare$
