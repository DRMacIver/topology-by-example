---
name: Lifting compact resolutions along an inducing surjection
kind: general
concerns: {properties: [k-analytic, compact]}
status: lean
lean: TopologyByExample.CompactlyAnalytic.of_inducing_surjection
---
## Statement

Let $p:X\to Y$ be a surjection such that the open sets of $X$ are exactly the inverse images of open sets of $Y$. If $Y$ is [K-analytic](../properties/k-analytic.md), so is $X$.

## Proof

Take an upper semicontinuous compact resolution $(K_f)$ of $Y$. The sets $p^{-1}(K_f)$ cover $X$. To check compactness of one of them, write each member of an open cover as $p^{-1}(V)$ with $V$ open in $Y$. The sets $V$ cover $K_f$ by surjectivity, so finitely many suffice.

For upper semicontinuity, the inclusion $p^{-1}(K_f)\subseteq p^{-1}(V)$ is equivalent to $K_f\subseteq V$. Thus the same neighbourhood of $f$ in Baire space works for both resolutions. $\blacksquare$
