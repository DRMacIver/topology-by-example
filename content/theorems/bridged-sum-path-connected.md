---
name: A bridged sum is path connected iff both summands are
kind: transfer
operator: bridged-sum
rule: iff-all
property: path-connected
status: lean
lean: TopologyByExample.BridgedSum.pathPreconnected_iff
---
## Statement

The [bridged sum](../operators/bridged-sum.md) $\operatorname{Br}(X,Y)$ is
[path connected](../properties/path-connected.md) if and only if $X$ and $Y$
are both path connected.

## Proof

A point of either summand can be joined to the interval by a path
within that summand if both summands are path connected. Joining along
the interval and concatenating paths then connects any two points.

Conversely, the retraction onto a nonempty summand sends a path
between two of its points to a path in the summand with the same
endpoints. An empty summand satisfies the condition vacuously. $\blacksquare$
