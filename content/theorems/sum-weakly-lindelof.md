---
name: A disjoint sum is weakly Lindelöf iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: weakly-lindelof
status: lean
lean: TopologyByExample.SumExtendedTransfers.weaklyLindelofSpace_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [weakly Lindelöf](../properties/weakly-lindelof.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are weakly Lindelöf.* Let $\mathcal{U}$ be an open cover of $X \sqcup Y$. Choose a countable subfamily $\mathcal{V} \subseteq \mathcal{U}$ whose traces on $X$ have dense union in $X$, and a countable subfamily $\mathcal{W} \subseteq \mathcal{U}$ whose traces on $Y$ have dense union in $Y$. Then $\mathcal{V} \cup \mathcal{W}$ is a countable subfamily of $\mathcal{U}$ whose union meets every nonempty open subset of $X \sqcup Y$, hence is dense in $X \sqcup Y$.

*If $X \sqcup Y$ is weakly Lindelöf.* Given an open cover $\mathcal{U}$ of $X$, choose a countable subfamily of $\mathcal{U} \cup \{Y\}$ with dense union in $X \sqcup Y$. Removing $Y$ if present leaves a countable subfamily of $\mathcal{U}$ whose union meets every nonempty open subset of $X$, hence is dense in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
