---
name: Arc connected spaces are path connected
kind: implication
hypotheses: [arc-connected]
conclusion: path-connected
status: lean
lean: instance
references: []
---
## Statement

Every [arc connected](../properties/arc-connected.md) space is
[path connected](../properties/path-connected.md).

## Proof

For distinct endpoints, an injective path is in particular a path. A point is joined to itself by the constant path. $\blacksquare$
