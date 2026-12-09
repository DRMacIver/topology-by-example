---
name: Noetherian spaces have a basis of compact open sets
kind: implication
hypotheses: [noetherian]
conclusion: compact-open-basis
status: lean
lean: instance
---
## Statement

Every [Noetherian](../properties/noetherian.md) space [has a basis of compact open sets](../properties/compact-open-basis.md).

## Proof

In a Noetherian space every open subset is compact, so the collection of all open sets is a base of compact open sets. $\blacksquare$
