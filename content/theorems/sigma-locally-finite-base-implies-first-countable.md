---
name: A σ-locally finite base implies first countability
kind: implication
hypotheses: [sigma-locally-finite-base]
conclusion: first-countable
status: lean
lean: instance
---
## Statement

Every space with a σ-locally finite base is first countable.

## Proof

Fix a point. In each locally finite family, only finitely many members contain that point. Across countably many families these give a countable neighbourhood basis. $\blacksquare$
