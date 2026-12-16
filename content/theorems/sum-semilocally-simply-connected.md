---
name: A disjoint sum is semilocally simply connected iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: semilocally-simply-connected
status: lean
lean: TopologyByExample.LocalHomotopy.sum_semiSimple_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is
[semilocally simply connected](../properties/semilocally-simply-connected.md)
if and only if $X$ and $Y$ are both semilocally simply connected.

## Proof

*Suppose both summands are semilocally simply connected.* A neighbourhood
of $x\in X$ in which every loop based at $x$ contracts in $X$ is also a
neighbourhood in the sum because $X$ is open there. The contractions
in $X$ work in the sum as well. The same argument applies in $Y$.

*Suppose the sum is semilocally simply connected.* Each nonempty summand
is a [retract](retract-semilocally-simply-connected.md) of the sum.
Fix a point in that summand and send the other summand to it. This map
is continuous since its restrictions to the summands are continuous.
An empty summand satisfies the condition vacuously. $\blacksquare$
