---
name: Spaces with Euler characteristic zero have open components
kind: implication
hypotheses: [euler-characteristic-zero]
conclusion: open-components
status: lean
lean: TopologyByExample.EulerComponents.openComponents
---
## Statement

Every space with [Euler characteristic zero](../properties/euler-characteristic-zero.md)
has [open components](../properties/open-components.md).

## Proof

There are only [finitely many path components](euler-characteristic-zero-finitely-many-path-components.md).
Each connected component is a union of path components, so there are
only finitely many connected components too. As each is closed, the
complement of any one of them is a finite union of closed sets and is
therefore closed. $\blacksquare$
