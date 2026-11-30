---
name: Indiscrete spaces are zero-dimensional
kind: implication
hypotheses: [indiscrete]
conclusion: zero-dimensional
status: lean
lean: instance
---
## Statement

Every [indiscrete](../properties/indiscrete.md) space is
[zero-dimensional](../properties/zero-dimensional.md).

## Proof

The only open sets, $\emptyset$ and the whole space, are also closed. So every open
set is open and closed, and the open and closed sets form a base. $\blacksquare$
