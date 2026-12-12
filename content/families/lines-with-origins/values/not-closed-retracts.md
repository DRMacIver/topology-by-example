---
property: closed-retracts
value: false
when: [nontrivial]
status: lean
lean: TopologyByExample.WithOrigins.not_closedRetracts
---
Project onto $\mathbb R$ by forgetting the copy index, then include $\mathbb R$
along one chosen copy. The projection is continuous since it is induced
by the continuous projection on the disjoint sum. The inclusion is the
restriction of the quotient map to one summand. Their composite retracts
the space onto the chosen copy. Every neighbourhood of another copy of
$0$ meets it, since $0$ is not isolated in $\mathbb R$. $\blacksquare$
