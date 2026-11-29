---
name: Initial segments are countable
status: lean
lean: TopologyByExample.OmegaOne.countable_Iio
order: 2
---
## Statement

For every $\alpha \in \omega_1$, the set $[0, \alpha) = \{s : s < \alpha\}$ is
countable.

## Proof

The ordinals less than $\alpha$ are exactly the elements of $\alpha$, so
$[0, \alpha)$ is the set $\alpha$, which is countable since $\alpha$ is a
countable ordinal. $\blacksquare$

Hence also $[0, \alpha] = [0, \alpha) \cup \{\alpha\}$ is countable.
