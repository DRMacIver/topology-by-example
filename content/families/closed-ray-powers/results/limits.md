---
name: 'Every sequence converges when countable sets have lower bounds'
order: 19
when: [lower]
status: lean
lean: TopologyByExample.RayPowers.sequence_limit
---
## Statement

If every countable subset of $A$ is bounded below, then every
sequence in $X$ converges.

## Proof

Choose at each coordinate a lower bound for all values there.
Every term dominates the resulting point and hence lies in every
neighbourhood of it by [specialisation](specialisation.md). $\blacksquare$
