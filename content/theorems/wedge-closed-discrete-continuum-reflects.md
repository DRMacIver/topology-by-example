---
name: Closed-point wedge sum reflects having a closed discrete set of size continuum
kind: transfer
operator: wedge
clauses:
  - [~result.closed-discrete-continuum, arg1.closed-discrete-continuum, arg2.closed-discrete-continuum]
status: lean
lean: TopologyByExample.wedge_closedDiscreteContinuum_reflects
---
## Statement

If the closed-point wedge sum $X \vee Y$ has a [closed discrete subset of cardinality at least $\mathfrak{c}$](../properties/closed-discrete-continuum.md), then at least one of $X$ or $Y$ does.

## Proof

If either summand lacks a closed point, $X \vee Y$ is a singleton and cannot contain a subset of cardinality $\mathfrak{c}$. Otherwise, a closed discrete subset $S \subseteq X \vee Y$ of cardinality at least $\mathfrak{c}$ pulls back along the two continuous inclusions to closed discrete subsets of $X$ and $Y$ whose images cover $S$. Since the sum of two cardinals strictly less than $\mathfrak{c}$ is strictly less than $\mathfrak{c}$, at least one pullback has cardinality at least $\mathfrak{c}$. $\blacksquare$
