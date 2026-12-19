---
name: The size of a dispersion set in an infinite Toronto space
kind: general
concerns:
  properties: [toronto, finite, has-countable-dispersion-set, totally-disconnected]
status: lean
lean: TopologyByExample.TorontoCategory.dispersion_card
---
## Statement

Suppose an infinite [Toronto space](../properties/toronto.md) $X$ is
not [totally disconnected](../properties/totally-disconnected.md).
Every dispersion set in $X$ has cardinality $|X|$.

## Proof

If $|D|<|X|$, then $|X\setminus D|=|X|$ by infinite cardinal arithmetic.
The Toronto property makes $X\setminus D$ homeomorphic to $X$, so it
cannot be totally disconnected. $\blacksquare$
