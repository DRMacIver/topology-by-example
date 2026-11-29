---
name: A disjoint sum is σ-compact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: sigma-compact
status: lean
lean: TopologyByExample.sigmaCompactSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [σ-compact](../properties/sigma-compact.md) if and only if $X$
and $Y$ are both σ-compact.

## Proof

*If $X$ and $Y$ are σ-compact.* Write $X = \bigcup_n K_n$ and $Y = \bigcup_n L_n$
with all $K_n$ and $L_n$ compact. Then $X \sqcup Y = \bigcup_n (K_n \cup L_n)$.
The sets $K_n$ and $L_n$ are compact in $X \sqcup Y$, since the inclusions of
the summands are continuous, so each $K_n \cup L_n$ is compact.

*If $X \sqcup Y$ is σ-compact.* Let $X \sqcup Y = \bigcup_n M_n$ with each $M_n$
compact. Since $X$ is closed in $X \sqcup Y$, each $M_n \cap X$ is a closed
subset of a compact set, and hence compact. Also $X = \bigcup_n (M_n \cap X)$.
Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
