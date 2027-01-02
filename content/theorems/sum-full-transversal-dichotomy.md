---
name: The full transversal dichotomy in disjoint sums
kind: transfer
operator: sum
rule: iff-all
property: full-transversal-dichotomy
status: lean
lean: TopologyByExample.Alpha.full_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ satisfies the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
if and only if both summands do.

## Proof

*From the summands to the sum.* Suppose both summands satisfy the
dichotomy. Given a countable $D\subseteq X\sqcup Y$ and $x\in D$,
let $K$ be the summand containing $x$. Since $K$ is open, every
subset of $D$ converging to $x$ lies in $K$ apart from finitely
many points. Thus the constant sequence $K_n=K$ witnesses the
covering condition in the [subspace test](transversal-full-subspaces.md),
which gives the dichotomy in the sum.

*From the sum to the summands.* Both summands embed in the sum, so
the conclusion follows from
[heredity of the full dichotomy](subspace-full-transversal.md).
$\blacksquare$
