---
name: "Spaces without nontrivial convergent sequences have property $\\alpha_{1}$"
kind: implication
hypotheses: [~has-nontrivial-convergent-sequence]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.of_no_sequence
---
## Statement

Spaces without nontrivial convergent sequences have property $\alpha_{1}$.

## Proof

Enumerating a countably infinite converging set without repetition would give an injective convergent sequence. Thus there are no families to consider. $\blacksquare$
