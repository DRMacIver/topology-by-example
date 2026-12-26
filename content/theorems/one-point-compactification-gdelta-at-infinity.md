---
name: 'When the point at infinity is $G_\delta$'
kind: general
concerns:
  properties: [gdelta-points, sigma-compact]
status: lean
lean: TopologyByExample.isGδ_infty_iff
---
## Statement

The singleton $\{\infty\}$ is a $G_\delta$ set in the
[one-point compactification](../operators/one-point-compactification.md)
of $X$ if and only if $X$ is a countable union of closed compact sets.

## Proof

The complements of open neighbourhoods of $\infty$ are precisely
the closed compact subsets of $X$. A sequence of those neighbourhoods
has intersection $\{\infty\}$ if and only if their complements cover $X$. $\blacksquare$
