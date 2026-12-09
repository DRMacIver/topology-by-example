---
name: Every nonempty indiscrete space admits a topological group structure
kind: implication
hypotheses: [indiscrete]
conditions: [nonempty]
conclusion: admits-topological-group-structure
status: lean
lean: TopologyByExample.indiscrete_nonempty_admitsTopologicalGroupStructure
---
## Statement

Every nonempty [indiscrete](../properties/indiscrete.md) space [admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

Every nonempty set $X$ carries a group structure: if $X$ has finite size $n \ge 1$ it is in bijection with $\mathbb{Z}/n\mathbb{Z}$, and if $X$ is infinite it is in bijection with $\bigoplus_{x \in X} \mathbb{Z}/2\mathbb{Z}$. Since every map into an indiscrete space is continuous, multiplication and inversion are continuous in the indiscrete topology on $X$. $\blacksquare$
