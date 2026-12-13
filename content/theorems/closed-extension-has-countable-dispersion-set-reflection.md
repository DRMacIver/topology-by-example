---
name: A closed extension reflects having a countable dispersion set
kind: transfer
operator: closed-extension
clauses:
  - [~result.has-countable-dispersion-set, arg1.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.ClosedExtension.hasCountableDispersionSet_of_closedExtension
lean_proof: "fun _ ↦ TopologyByExample.ClosedExtension.hasCountableDispersionSet_of_closedExtension (X := X)"
---
## Statement

If $X^+$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md), then so does $X$.

## Proof

Let $D \subseteq X^+$ be countable with $X^+ \setminus D$ [totally disconnected](../properties/totally-disconnected.md). Then $D \cap X$ is countable in $X$, and its complement $X \setminus (D \cap X)$ embeds as a subset of $X^+ \setminus D$, so every connected subset of it has at most one point. $\blacksquare$
