---
name: A bridged sum is connected iff both summands are
kind: transfer
operator: bridged-sum
rule: iff-all
property: connected
status: lean
lean: TopologyByExample.BridgedSum.preconnected_iff
---
## Statement

The [bridged sum](../operators/bridged-sum.md) $\operatorname{Br}(X,Y)$ is
[connected](../properties/connected.md) if and only if $X$ and $Y$
are both connected.

## Proof

Suppose both summands are connected. The joining interval is connected,
and each nonempty summand meets it at its attachment point. Their union
is therefore connected.

Conversely, each nonempty summand is a continuous image of the sum by
retraction. A continuous image of a connected space is connected, and
the empty space is connected as well. $\blacksquare$
