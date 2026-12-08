---
name: A disjoint sum is punctiform iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: punctiform
status: lean
lean: TopologyByExample.PolishSpaces.sum_punctiform_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [punctiform](../properties/punctiform.md) if and only if both $X$ and $Y$ are punctiform.

## Proof

Every compact connected subset of $X \sqcup Y$ lies wholly in one clopen summand, so the nondegenerate continua in $X \sqcup Y$ are precisely those in $X$ and those in $Y$. $\blacksquare$
