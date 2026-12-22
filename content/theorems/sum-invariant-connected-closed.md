---
name: A connected summand with a closed point
kind: general
concerns: {properties: [connected, has-closed-point], operators: [sum]}
status: lean
lean: TopologyByExample.HomeoGroups.sum_invariant_of_connected_closed
---
## Statement

If $X$ is [connected](../properties/connected.md) with a
[closed point](../properties/has-closed-point.md) and $Y$ has no
closed point, every homeomorphism of $X\sqcup Y$ preserves both
summands.

## Proof

The image of $X$ is connected, so it lies in a single summand.
The image of a closed point of $X$ is closed in the sum, and hence
lies in $X$. Thus $X$ maps into $X$. Applying the same argument to
the inverse gives equality. $\blacksquare$
