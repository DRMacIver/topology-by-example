---
name: The partial transversal dichotomy in disjoint sums
kind: transfer
operator: sum
rule: iff-all
property: partial-transversal-dichotomy
status: lean
lean: TopologyByExample.Alpha.partial_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ satisfies the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
if and only if both summands do.

## Proof

*From the summands to the sum.* Suppose both summands satisfy the
dichotomy. Let $S_n$ be pairwise disjoint countably infinite sets
converging to $x$ in the sum. The summand $K$ containing $x$ is open,
so $S_n\setminus K$ is finite for each $n$. The traces $S_n\cap K$
are still disjoint countably infinite sets and converge to $x$ in $K$.

Apply the dichotomy in $K$. A set converging to $x$ and meeting
infinitely many traces in infinite sets does the same for the
original rows. A thinning of the traces is also a thinning of the
rows. Every infinite partial transversal of that thinning lies in
$K$, so it converges to $x$ in the sum exactly when it does in
$K$. Thus either alternative in $K$ gives the corresponding
alternative in the sum.

*From the sum to the summands.* Each summand is a subspace of the
sum and [the partial dichotomy is hereditary](subspace-partial-transversal.md).
$\blacksquare$
