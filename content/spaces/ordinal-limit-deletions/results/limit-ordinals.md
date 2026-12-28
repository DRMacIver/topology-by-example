---
name: Uncountably many limit ordinals
status: lean
lean: TopologyByExample.RefinedOmegaOne.large_remainder
order: 1
---
## Statement

The set $F$ of nonzero limit ordinals in $[0,\omega_1]$ is uncountable.

## Proof

For each countable ordinal $\alpha$, the ordinal $\alpha+\omega$ is
a countable limit ordinal greater than $\alpha$. Thus $F\cap\omega_1$
is unbounded in $\omega_1$, whereas every countable subset of
$\omega_1$ is [bounded](../../omega-one/results/countable-sets-bounded.md).
$\blacksquare$
