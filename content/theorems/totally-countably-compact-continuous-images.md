---
name: 'Continuous images of totally countably compact spaces'
kind: general
concerns:
  properties: [totally-countably-compact]
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.image
---
## Statement

If $f:X\to Y$ is a continuous surjection and $X$ is
[totally countably compact](../properties/totally-countably-compact.md),
then so is $Y$.

## Proof

Lift a sequence in $Y$ to one in $X$ by choosing a preimage for each term.
Some compact set $K$ contains infinitely many terms of the lift. Its compact
image $f[K]$ contains the corresponding terms of the original sequence. $\blacksquare$
