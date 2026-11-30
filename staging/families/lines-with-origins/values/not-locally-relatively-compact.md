---
property: locally-relatively-compact
value: false
when: [infinite]
status: lean
lean: TopologyByExample.LineWithOrigins.not_locallyRelativelyCompactSpace
---
Let $0_i$ be an origin and $U$ an open set containing it. The closure of $U$
[contains every origin](../results/closure-contains-all-origins.md), infinitely many of them,
while [a compact set contains only finitely many origins](../results/compact-sets-contain-finitely-many-origins.md).
So $\overline{U}$ is not compact. $\blacksquare$
