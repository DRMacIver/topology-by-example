---
name: A connected non-T₀ summand beside a T₀ space
kind: general
concerns: {properties: [connected, t0], operators: [sum]}
status: lean
lean: TopologyByExample.HomeoGroups.sum_invariant_of_non_t0
---
## Statement

If $X$ is [connected](../properties/connected.md) and fails
[T₀](../properties/t0.md), while $Y$ is T₀, every homeomorphism of
the [sum](../operators/sum.md) $X\sqcup Y$ preserves both summands.

## Proof

The image of $X$ is connected, so lies in a single summand.
It cannot lie in $Y$, since all subspaces of $Y$ are T₀.
Consequently $X$ maps into $X$. Applying the same argument to
the inverse gives equality. $\blacksquare$
