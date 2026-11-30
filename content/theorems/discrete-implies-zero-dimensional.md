---
name: Discrete spaces are zero-dimensional
kind: implication
hypotheses: [discrete]
conclusion: zero-dimensional
status: lean
lean: instance
---
## Statement

Every [discrete](../properties/discrete.md) space is
[zero-dimensional](../properties/zero-dimensional.md).

## Proof

In a discrete space every subset is open, so every subset is also closed. So every
open set is open and closed, and the open and closed sets form a base.
$\blacksquare$
