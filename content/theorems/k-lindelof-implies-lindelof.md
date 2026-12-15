---
name: '$k$-Lindelöf spaces are Lindelöf'
kind: implication
hypotheses: [k-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.k2_1
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.k2_1 _ _ h1)"
---
## Statement

$k$-Lindelöf spaces are Lindelöf.

## Proof

Consider an open cover with no finite subcover. The finite unions of its members are proper open
sets. Every compact set is contained in one of these unions, so they form a $k$-cover. Take a
countable subfamily which is still a $k$-cover. It covers all singletons. Writing each selected
union as a union of finitely many original members gives a countable subcover. $\blacksquare$
