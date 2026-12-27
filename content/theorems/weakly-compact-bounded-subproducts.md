---
name: 'Restricting open sets to subproducts with a compact factor'
kind: general
concerns:
  properties: [weakly-compact-bounded]
status: lean
lean: TopologyByExample.WeaklyCompactBoundedSpace.restrict
---
## Statement

If $Y$ is [weakly compact-bounded](../properties/weakly-compact-bounded.md)
and $(W_n)$ is a sequence of nonempty open sets in $X\times Y$, some
compact subset $K$ of $Y$ makes $X\times K$ meet infinitely many terms
of the sequence.

## Proof

The projections of $W_n$ on $Y$ are nonempty and open.
Take a compact set $K$ meeting infinitely many of these projections.
Then $X\times K$ meets each corresponding $W_n$. $\blacksquare$
