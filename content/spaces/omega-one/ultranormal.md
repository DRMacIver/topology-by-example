---
value: true
status: lean
lean: TopologyByExample.SatV3.omegaOne_ultranormalSpace
---
Let $A$ and $B$ be disjoint closed subsets of $\omega_1$. Two closed unbounded subsets of $\omega_1$ always meet: if both were unbounded, alternately choosing points of $A$ and of $B$ gives a strictly increasing sequence whose supremum $\mu$ is a countable limit ordinal that is a limit of points of $A$ and of points of $B$, hence lies in both. So one of the sets, say $A$, is bounded, and then it is a closed subset of a compact interval $[0, \beta]$, so compact.

Every point of $\omega_1$ has a base of clopen neighbourhoods: $\{0\}$ at $0$, and the intervals $(\gamma, \delta]$ at nonzero ordinals. Each point of $A$ therefore has a clopen neighbourhood missing the closed set $B$. Finitely many of these cover $A$, and their union $U$ is clopen with $A \subseteq U$ and $U \cap B = \varnothing$. If instead $B$ is the bounded set, apply this with the roles exchanged and take the complement of the resulting clopen set. $\blacksquare$
