---
name: 'Second countable spaces are $k$-Lindelöf'
kind: implication
hypotheses: [second-countable]
conclusion: k-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.k4_1
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.k4_1 _ _ inferInstance)"
---
## Statement

Second countable spaces are $k$-Lindelöf.

## Proof

Fix a countable base and a $k$-cover. For every finite union of basic open sets contained in a cover
member, choose one such member. This gives countably many choices. Each compact set $K$ lies in a
cover member $U$, and finitely many basic open subsets of $U$ cover $K$. The choice for their union
contains $K$. $\blacksquare$
