---
property: second-category
value: true
when: [uncountable]
status: lean
lean: TopologyByExample.CocountableTopology.not_isMeagre_univ
---
We show that $X$ is not the union of countably many nowhere dense sets.

Let $N \subseteq X$ be nowhere dense. Its closure $\overline{N}$ is closed, so it is
countable or equal to $X$. It is not $X$: otherwise its interior would be $X$, which is
nonempty since $X$ is uncountable, whereas $N$ is nowhere dense. So $\overline{N}$ is
countable, and so is $N$.

A countable union of nowhere dense sets is therefore a countable union of countable
sets, which is countable. Since $X$ is uncountable, it is not such a union.
$\blacksquare$
