---
name: 'A sum is Dieudonné complete iff both summands are'
kind: transfer
operator: sum
rule: iff-all
property: dieudonne-complete
status: lean
lean: TopologyByExample.dieudonneComplete_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X\sqcup Y$ is
[Dieudonné complete](../properties/dieudonne-complete.md) if and only if
$X$ and $Y$ both are.

## Proof

Each summand is a [closed subspace](closed-subspace-dieudonne-complete.md),
giving one direction.

Conversely, take complete compatible uniformities on $X$ and $Y$.
Use as a basis of entourages on the sum all sets $U\cup V$ with $U$
and $V$ entourages of $X$ and $Y$, respectively. Composition and
inversion act separately on the two summands, so this gives a uniformity
inducing the sum topology.

A Cauchy filter contains a set whose square lies in
$(X\times X)\cup(Y\times Y)$. This set lies in one summand, so the
filter restricts to a Cauchy filter on that summand. Its limit there
is a limit in the sum. $\blacksquare$
