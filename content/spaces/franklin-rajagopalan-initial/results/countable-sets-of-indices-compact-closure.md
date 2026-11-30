---
name: Every countable set of indices has compact closure
status: lean
lean: TopologyByExample.FranklinRajagopalanInitial.isCompact_closure_image_indexPoint
order: 6
---
## Statement

For every countable set $s$ of countable ordinals, the closure in $X_1$ of the set
of indices in $s$ is compact.

## Proof

Since [every countable subset of $\omega_1$ is bounded above](../../omega-one/results/countable-sets-bounded.md),
$s$ has an upper bound $b < \omega_1$, and the indices in $s$ lie in $D_b$. The set
$D_b$ lies in $X_1$ and is compact, open and closed in $X$, since
[the basic sets are compact, open and closed](../../franklin-rajagopalan-space/results/basic-sets-compact-clopen.md);
so it is compact and closed in $X_1$. The closure of the indices in $s$ is a closed
subset of $D_b$, and hence compact. $\blacksquare$
