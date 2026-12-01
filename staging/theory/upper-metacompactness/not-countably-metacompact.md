---
property: countably-metacompact
value: false
when: [nonempty, no-bot, countable-coinitial]
status: lean
lean: TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial
---
Fix a point $p$ and let $\mathcal V$ be a point-finite open cover. Only finitely
many members of $\mathcal V$ contain $p$, and these already cover the space.
Indeed, for any $x$, some member contains $\min(x,p)$. Open sets are upward
closed, so this member contains both $p$ and $x$.

If every countable open cover had a point-finite open refinement, choosing an
original cover member containing each member of the resulting finite subcover
would show that the space is countably compact. But a countable coinitial
subset gives an [open cover by rays with no finite subcover](not-countably-compact.md)
when the order has no least element. $\blacksquare$
