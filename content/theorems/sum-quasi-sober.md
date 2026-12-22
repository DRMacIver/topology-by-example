---
name: A disjoint sum is quasi-sober iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: quasi-sober
status: lean
lean: TopologyByExample.SumExtendedTransfers.quasiSober_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [quasi-sober](../properties/quasi-sober.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are quasi-sober.* Let $S \subseteq X \sqcup Y$ be a nonempty irreducible closed set. Because $X \sqcup Y = X \cup Y$ is a union of two closed sets, $S$ lies in $X$ or in $Y$. If $S \subseteq X$, then $S$ is an irreducible closed subset of $X$, hence $S = \overline{\{x\}}$ in $X$ for some $x \in X$. Since $X$ is closed in $X \sqcup Y$, the closure of $\{x\}$ in $X \sqcup Y$ is also $S$. Exchanging the roles of $X$ and $Y$ handles $S \subseteq Y$.

*If $X \sqcup Y$ is quasi-sober.* A nonempty irreducible closed subset $S$ of $X$ is irreducible and closed in $X \sqcup Y$, so $S = \overline{\{z\}}$ in $X \sqcup Y$ for some $z \in S \subseteq X$. Since $X$ is open in $X \sqcup Y$, intersecting with $X$ gives $S = \overline{\{z\}}$ in $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
