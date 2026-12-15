---
name: A product of two k₂-Hausdorff spaces is k₂-Hausdorff
kind: transfer
operator: product
rule: all-implies
property: k2-hausdorff
status: lean
lean: TopologyByExample.SatX1.kTwoHausdorff_prod
---
## Statement

If $X$ and $Y$ are [$k_2$-Hausdorff](../properties/k2-hausdorff.md), so is $X \times Y$.

## Proof

Let $K$ be a compact Hausdorff space and $f = (f_1, f_2)$, $g = (g_1, g_2) : K \to X \times Y$ continuous maps. A point $z$ satisfies $f(z) = g(z)$ exactly when $f_1(z) = g_1(z)$ and $f_2(z) = g_2(z)$. So $\{f = g\}$ is the intersection of $\{f_1 = g_1\}$ and $\{f_2 = g_2\}$. The coordinates $f_1, g_1 : K \to X$ and $f_2, g_2 : K \to Y$ are continuous, so each of these two sets is closed, and so is their intersection. $\blacksquare$
