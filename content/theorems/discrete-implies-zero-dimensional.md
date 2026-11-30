---
name: Discrete spaces are zero-dimensional
kind: implication
hypotheses: [discrete]
conclusion: zero-dimensional
cross_ids:
  pi-base: [T000035, T000042, T000043, T000085, T000119, T000133, T000149, T000218, T000274, T000307, T000610, T000750, T000794]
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
