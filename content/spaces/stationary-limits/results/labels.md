---
name: Stationary fibres on $\omega_1$
order: 1
status: lean
lean: TopologyByExample.StationaryLimits.exists_labels
---
## Statement

The [labelling](../index.md) $\ell:\omega_1\to\omega_1$
can be chosen so that each fibre is stationary.

## Proof

Use Ulam's matrix. For each $\beta<\omega_1$ choose an injection
$e_\beta:\beta\to\mathbb N$. For fixed $\xi<\omega_1$ the sets
$$
A_{\xi,n}=\{\beta>\xi:e_\beta(\xi)=n\}
$$
cover the tail above $\xi$, so at least one is stationary.
Indeed a countable intersection of closed unbounded sets is
closed unbounded. To obtain a point of the intersection above
any bound, choose a strictly increasing sequence visiting each
set infinitely often and take its supremum.

Some fixed $n$ therefore works for uncountably many $\xi$.
For this $n$ the cells $A_{\xi,n}$ are pairwise disjoint by
injectivity. Assign a different ordinal to each of $\aleph_1$
stationary cells, using every ordinal below $\omega_1$, and label
the remaining points arbitrarily. $\blacksquare$
