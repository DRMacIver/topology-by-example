---
name: A disjoint sum is K-analytic iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: k-analytic
status: lean
lean: TopologyByExample.CompactlyAnalytic.sum_iff
---
## Statement

$X\sqcup Y$ is [K-analytic](../properties/k-analytic.md) if and only if $X$ and $Y$ are both K-analytic.

## Proof

The summands are closed in $X\sqcup Y$, and [closed subspaces of K-analytic spaces](k-analytic-closed-subspaces.md) are K-analytic.

Conversely let $(K_f)$ and $(L_f)$ be families of compact sets for $X$ and $Y$ as in the definition. For $f\in\mathbb N^{\mathbb N}$ let $f'$ be the sequence
$f(1),f(2),\dots$. Let $M_f$ be $K_{f'}$ if $f(0)=0$ and $L_{f'}$ otherwise. These sets are compact and cover $X\sqcup Y$. If
$M_f$ is contained in an open set $W$, then so is $M_g$ whenever $g(0)=f(0)$ and $g'$ is close enough to $f'$. $\blacksquare$
