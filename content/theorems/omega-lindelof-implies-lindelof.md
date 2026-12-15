---
name: '$\omega$-Lindelöf spaces are Lindelöf'
kind: implication
hypotheses: [omega-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.k2_2
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.k2_2 _ _ h1)"
---
## Statement

$\omega$-Lindelöf spaces are Lindelöf.

## Proof

Consider an open cover with no finite subcover. The finite unions of its members are proper open
sets. Every finite set is contained in one of these unions, so they form an $\omega$-cover. Take a
countable subfamily which is still an $\omega$-cover. It covers all singletons. Writing each selected
union as a union of finitely many original members gives a countable subcover. $\blacksquare$
