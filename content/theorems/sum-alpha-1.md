---
name: 'A disjoint sum is $\alpha_{1}$ iff both summands are'
kind: transfer
operator: sum
rule: iff-all
property: alpha-1
axioms: []
status: lean
lean: TopologyByExample.Alpha.one_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[$\alpha_{1}$](../properties/alpha-1.md) if and only if both summands are.

## Proof

Suppose both summands have the property. For a common limit $x \in X$,
each input set $S_n$ has only finitely many points outside $X$, since
$X$ is an open neighbourhood of $x$. The traces $S_n \cap X$ are thus
countably infinite and converge to $x$ in $X$. Apply $\alpha_1$ there.
The resulting set converges also in the sum, and it misses only finitely
many points of each $S_n$ since we discarded only finitely many when
taking the trace. The argument for $x \in Y$ is identical.

Conversely, apply the property in the sum to sets in a single summand.
The resulting set lies in the union of the input sets and hence in the
summand, where it still converges. $\blacksquare$
