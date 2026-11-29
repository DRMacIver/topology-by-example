---
name: A disjoint sum is metrizable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: metrizable
axioms: []
status: lean
lean: TopologyByExample.metrizableSpace_sum_iff
---
## Statement

$X \sqcup Y$ is metrizable if and only if $X$ and $Y$ both are.

## Proof

Suppose $d_X$, $d_Y$ are metrics inducing the topologies of $X$ and $Y$.
Replacing each by $\min(d, 1)$ changes no ball of radius at most $1$, so does
not change the topology; assume both are bounded by $1$. Define $d$ on
$X \sqcup Y$ to be $d_X$ on $X$, $d_Y$ on $Y$ and $2$ between a point of $X$ and
a point of $Y$. The triangle inequality holds: if the three points lie in one
summand it is that summand's; otherwise two of the three distances are $2$ and
the third is at most $2$. For $r \le 1$ the $d$-ball of radius $r$ about a point
of $X$ is its $d_X$-ball, and similarly for $Y$. The balls of radius at most
$1$ form a base for the topology of any metric, and the balls of radius at
most $1$ of the two summands form a base for the sum topology; these are the
same family, so $d$ induces the sum topology. Conversely, the restriction of a
metric inducing the topology of $X \sqcup Y$ to $X$ induces the subspace
topology, which is that of $X$; likewise for $Y$. $\blacksquare$

## Lean

Mathlib has no `MetrizableSpace (X ⊕ Y)` instance at our pin. Our file
`lean/TopologyByExample/Operators/Sum.lean` adds it, from Mathlib's
`Metric.metricSpaceSum` (whose distance between the summands is larger than
the one above but does the same job), and proves the equivalence.
