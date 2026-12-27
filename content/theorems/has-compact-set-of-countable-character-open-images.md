---
name: Nonempty compact sets of countable character under continuous open maps
kind: general
concerns:
  properties: [has-compact-set-of-countable-character]
status: lean
lean: TopologyByExample.HasCompactSetOfCountableCharacter.image
---
## Statement

Let $f\colon X\to Y$ be a continuous open map.
If $X$ has [a nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md), then so does $Y$.

## Proof

Suppose $L$ is a compact set in $X$ with a countable outer base.
Its image is compact and the images of the base members are open
neighbourhoods of $f[L]$. They form an outer base since the preimage
of any open neighbourhood of $f[L]$ is an open neighbourhood of $L$.

Taking $L$ nonempty makes its image nonempty. $\blacksquare$
