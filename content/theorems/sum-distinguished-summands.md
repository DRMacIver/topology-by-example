---
name: Distinguishing summands by size or closed points
kind: general
concerns:
  properties: [connected, has-closed-point, van-douwen-d-space, homogeneous]
  operators: [sum]
status: lean
lean: TopologyByExample.HomeoGroups.distinguished_summands
---
## Statement

Let $X$ and $Y$ be nonempty spaces. Suppose either of the following
conditions holds.

* $X$ is [connected](../properties/connected.md) and $|X|>|Y|$.
* $X$ has no [closed points](../properties/has-closed-point.md)
  and $Y$ is a [D-space](../properties/van-douwen-d-space.md).

Then every homeomorphism of the [sum](../operators/sum.md)
$X\sqcup Y$ preserves both summands. In particular the sum is
not [homogeneous](../properties/homogeneous.md) and the
[action tests for invariant summands](sum-invariant-action-tests.md)
apply.

## Proof

In the first case a homeomorphism takes $X$ into one summand by
connectedness. Its cardinality rules out $Y$, so the homeomorphism
takes $X$ into itself. Applying this to the inverse gives equality.
The second case follows by
[distinguishing the summands by closed points](sum-invariant-closed-point.md).
In either case no homeomorphism can move a point of $X$ to a
point of $Y$. $\blacksquare$
