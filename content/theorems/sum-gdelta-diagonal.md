---
name: A disjoint sum has a Gδ diagonal iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: gdelta-diagonal
status: lean
lean: TopologyByExample.SumExtendedTransfers.gDeltaDiagonal_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md) if and only if both $X$ and $Y$ do.

## Proof

*If $X$ and $Y$ have $G_\delta$ diagonals.* Write $\Delta_X = \bigcap_n U_n$ with $U_n \subseteq X \times X$ open and $\Delta_Y = \bigcap_n V_n$ with $V_n \subseteq Y \times Y$ open. Since $X \times X$ and $Y \times Y$ are open and disjoint in $(X \sqcup Y) \times (X \sqcup Y)$, each $U_n \cup V_n$ is open in $(X \sqcup Y)^2$ and $\bigcap_n (U_n \cup V_n) = \Delta_X \cup \Delta_Y = \Delta_{X \sqcup Y}$.

*If $X \sqcup Y$ has a $G_\delta$ diagonal.* The preimage of $\Delta_{X \sqcup Y}$ under the continuous inclusion $X \times X \hookrightarrow (X \sqcup Y)^2$ is $\Delta_X$, which is therefore a $G_\delta$ set in $X \times X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
