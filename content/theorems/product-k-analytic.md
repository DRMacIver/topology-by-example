---
name: A product of two nonempty spaces is K-analytic iff both factors are
kind: transfer
operator: product
rule: iff-all
property: k-analytic
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CompactlyAnalytic.prod
status: lean
lean: TopologyByExample.CompactlyAnalytic.prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X\times Y$ is [K-analytic](../properties/k-analytic.md) if and only if $X$ and $Y$ are both
K-analytic.

## Proof

If $X\times Y$ is K-analytic, then so are $X$ and $Y$, as they are [continuous images](k-analytic-continuous-images.md) of it.

Conversely let $(K_f)$ and $(L_f)$ be families of compact sets for $X$ and $Y$ as in the definition. For $f\in\mathbb N^{\mathbb N}$ let $f_0$ and $f_1$ be its
subsequences at even and odd positions, and put $M_f=K_{f_0}\times L_{f_1}$. These sets are compact and cover $X\times Y$, since
$f_0$ and $f_1$ can be prescribed independently. If $M_f$ is contained in an open set $W$, the tube lemma gives open sets
$U\supseteq K_{f_0}$ and $V\supseteq L_{f_1}$ with $U\times V\subseteq W$. For all $g$ near $f$ we have $K_{g_0}\subseteq U$ and $L_{g_1}\subseteq V$, so
$M_g\subseteq W$. $\blacksquare$
