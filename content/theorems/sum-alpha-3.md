---
name: The α₃ property in sums
kind: transfer
operator: sum
rule: iff-all
property: alpha-3
status: lean
lean: TopologyByExample.Alpha.sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ has
[property $\alpha_3$](../properties/alpha-3.md) if and only if both summands do.

## Proof

*From the summands to the sum.* Suppose countably infinite sets $S_n$
converge to the same point $x$. Denote the summand containing $x$ by $Z$.
Since $Z$ is open, $S_n\cap Z$ omits only finitely many points of $S_n$.
Apply $\alpha_3$ in $Z$ to these traces. The resulting set still converges
to $x$ in the sum and meets infinitely many $S_n$ in infinite sets.

*From the sum to the summands.* For sets in either summand converging to a
point of that summand, apply $\alpha_3$ in the sum. The resulting set lies in
their union, hence in that summand, where it still converges to the same point. $\blacksquare$
