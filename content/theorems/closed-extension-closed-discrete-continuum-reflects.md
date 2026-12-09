---
name: A closed extension reflects having a closed discrete set of size continuum
kind: transfer
operator: closed-extension
clauses:
  - [~result.closed-discrete-continuum, arg1.closed-discrete-continuum]
status: lean
lean: TopologyByExample.closedExtension_closedDiscreteContinuum_reflects
---
## Statement

If the closed extension $X^*$ has a [closed discrete subset of cardinality at least $\mathfrak{c}$](../properties/closed-discrete-continuum.md), then so does $X$.

## Proof

Let $S \subseteq X^*$ be closed and discrete with $|S| \ge \mathfrak{c}$. Its trace $S \cap X$ is closed and discrete in $X$, and removing at most the single added point leaves $|S \cap X| \ge \mathfrak{c}$. $\blacksquare$
