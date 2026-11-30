---
name: Countable sets give the discrete space
status: lean
lean: TopologyByExample.Fortissimo.discreteTopology
order: 4
---
## Statement

Let $X$ be countable. Then the fortissimo space on $X \cup \{p\}$ is discrete.

## Proof

Every subset of $X$ is open, and every set containing $p$ has a complement contained in the
countable set $X$, so it is open too. $\blacksquare$
