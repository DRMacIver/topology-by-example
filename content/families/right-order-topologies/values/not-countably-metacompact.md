---
property: countably-metacompact
value: false
when: [nonempty, no-bot, countable-coinitial]
status: lean
lean: TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial
---
Since $X$ is nonempty, fix a point $p \in X$, and let $\mathcal{V}$ be any point-finite open cover of $X$. Only finitely many members of $\mathcal{V}$ contain $p$, and these already cover $X$: for any $x \in X$, some member $V \in \mathcal{V}$ contains $\min(x, p)$, and because open sets are upper sets, $V$ contains both $p$ and $x$.

If every countable open cover had a point-finite open refinement, choosing a member of the original cover containing each member of the resulting finite subcover would give a finite subcover, making $X$ countably compact. However, when $X$ has no least element and admits a countable coinitial subset, there is an [open cover by rays with no finite subcover](not-countably-compact.md). $\blacksquare$
