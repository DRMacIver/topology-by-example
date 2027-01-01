---
name: 'The converging sets form an $F_\sigma$ family'
order: 4
status: lean
lean: TopologyByExample.Alpha.TransversalStars.Coarse.codes_eq_iUnion_closed
---
## Statement

For any sequence $f:\mathbb N\to T$, the family
$$
\{I\subseteq\mathbb N:f[I]\text{ converges to the root}\}
$$
is [$F_\sigma$](../../../glossary/g-delta-and-f-sigma-sets.md)
in $2^{\mathbb N}$, identifying sets of indices with their
characteristic functions and using discrete two-point factors.

## Proof

For every $I$ the set $f[I]$ converges to the root
[exactly when it does in the original space](convergence.md).
The family is therefore the
[$F_\sigma$ family for the original topology](../../star-branch-space/results/convergence-codes.md).
$\blacksquare$
