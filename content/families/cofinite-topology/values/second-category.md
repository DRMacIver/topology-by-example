---
property: second-category
value: true
when: [uncountable]
status: lean
lean: TopologyByExample.CofiniteTopology.not_isMeagre_univ
---
We show that $X$ is not the union of countably many nowhere dense sets.

Let $N \subseteq X$ be nowhere dense. Its closure $\overline{N}$ is closed, so it
is finite or equal to $X$. It is not $X$: the interior of $X$ is $X$, which is
nonempty since $X$ is uncountable, while $\overline{N}$ has empty interior. So
$\overline{N}$ is finite, and so is $N$.

A countable union of nowhere dense sets is therefore a countable union of finite
sets, which is countable. Since $X$ is uncountable, it is not such a union.
$\blacksquare$
