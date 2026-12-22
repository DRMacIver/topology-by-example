---
name: Invariant summands distinguished by isolated points in open subsets
kind: general
concerns: {properties: [artinian, t0, has-isolated-point], operators: [sum]}
status: lean
lean: TopologyByExample.HomeoGroups.sum_invariant_of_no_isolated
---
## Statement

Suppose $X$ has no [isolated point](../properties/has-isolated-point.md)
and $Y$ is an [Artinian](../properties/artinian.md)
[T₀ space](../properties/t0.md). Every homeomorphism of the
[topological sum](../operators/sum.md) $X\sqcup Y$ preserves both
summands.

## Proof

Every nonempty open subset of $Y$ contains an isolated point.
Indeed, choose a minimal nonempty open subset inside it. Any two
points of this smaller set have the same open neighbourhoods by
minimality, so it is a singleton.

If a homeomorphism took a point of $X$ into $Y$, the image of
$X$ would therefore contain an isolated point of $Y$. Its inverse
image would be an isolated point of $X$. Hence $X$ maps into
itself, and applying the argument to the inverse gives equality.
$\blacksquare$
