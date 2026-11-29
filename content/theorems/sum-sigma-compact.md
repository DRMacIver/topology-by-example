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

*If $X$ and $Y$ are σ-compact.* If $X = \bigcup_n K_n$ and
$Y = \bigcup_n L_n$ with all $K_n$, $L_n$ compact, then
$X \sqcup Y = \bigcup_n (K_n \cup L_n)$, and each $K_n \cup L_n$ is compact,
being a union of two compact sets (the inclusions of the summands are
continuous).

*If $X \sqcup Y$ is σ-compact.* Let $X \sqcup Y = \bigcup_n M_n$ with each
$M_n$ compact. Since $X$ is closed in $X \sqcup Y$, each $M_n \cap X$ is a
closed subset of a compact set, hence compact, and $X = \bigcup_n (M_n \cap X)$.
Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
