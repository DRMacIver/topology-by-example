---
name: "Compact closures of points under a point-finite base"
kind: implication
hypotheses: [point-finite-base]
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.HasPointFiniteBase.compact_closure
---
## Statement

In a space with a [point-finite base](../properties/point-finite-base.md)
all [point closures are compact](../properties/compact-point-closures.md).

## Proof

Every basic open set meeting $\overline{\{x\}}$ contains $x$.
Thus only finitely many basic open sets meet this closure.
For a cover of the closure by open sets of $X$, choose for each such basic open set
one cover member containing it whenever possible. These choices
cover $\overline{\{x\}}$, since each point in it has a basic neighbourhood
inside a cover member. $\blacksquare$
