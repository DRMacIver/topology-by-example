---
name: 'Countable spaces are $\omega$-Rothberger'
kind: implication
hypotheses: [countable]
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.ForbiddenTriples.k3_1
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.k3_1 _ _ inferInstance)"
---
## Statement

Countable spaces are $\omega$-Rothberger.

## Proof

List all finite subsets of the space as $F_0,F_1,\ldots$, allowing repetitions. From the $n$th
$\omega$-cover choose a member containing $F_n$. The chosen sets form an $\omega$-cover. $\blacksquare$
