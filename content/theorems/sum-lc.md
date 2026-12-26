---
name: A disjoint sum is $LC$ iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: lc
status: lean
lean: TopologyByExample.LocalHomotopy.sum_lc_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[$LC$](../properties/lc.md) if and only if both summands are $LC$.

## Proof

*Suppose both summands are $LC$.* Let $U$ be a neighbourhood of a point
$x$ in the sum, and let $S$ be the summand containing $x$. Choose a
neighbourhood $V$ of $x$ in $S$ that contracts in $U \cap S$.
Since $S$ is open, $V$ is a neighbourhood in the sum. Composing the
contraction with the inclusion $U \cap S \hookrightarrow U$ gives the
required contraction in $U$.

*Suppose the sum is $LC$.* Let $U$ be a neighbourhood of $x$ in a
summand $S$. Since $S$ is open, $U$ is also a neighbourhood in the sum.
Choose a smaller neighbourhood contracting in $U$. It lies in $S$,
and so does the entire contraction. $\blacksquare$
