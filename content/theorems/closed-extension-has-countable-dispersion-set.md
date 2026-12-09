---
name: A closed extension preserves having a countable dispersion set
kind: transfer
operator: closed-extension
clauses:
  - [~arg1.has-countable-dispersion-set, result.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.closedExtension_hasCountableDispersionSet
---
## Statement

If $X$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md), then so does its closed extension $X^*$.

## Proof

If $D \subseteq X$ is countable with totally disconnected complement $X \setminus D$, then $D \cup \{\infty\}$ is countable in $X^*$ and its complement is homeomorphic to $X \setminus D$, hence totally disconnected. $\blacksquare$
