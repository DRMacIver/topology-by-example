---
name: Continuous images preserve the Gerlits–Nagy γ-property
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagy.of_continuous_surjective
---
## Statement

Suppose every open [$\omega$-cover](gamma-and-omega-covers.md) of $X$
contains a $\gamma$-cover. Every continuous image of $X$ has the same
property.

## Proof

Let $f\colon X\to Y$ be a continuous surjection and let $\mathcal U$
be an open $\omega$-cover of $Y$. The sets $f^{-1}(U)$ for
$U\in\mathcal U$ are open and proper. Each finite subset of $X$ lies in
one of them, since its image lies in a member of $\mathcal U$.

Choose a $\gamma$-cover from these inverse images. The corresponding
members of $\mathcal U$ are infinitely many. For $y\in Y$ choose
$x\in f^{-1}(\{y\})$. A chosen member misses $y$ exactly when its
inverse image misses $x$, which happens only finitely often.
Thus the chosen sets form a $\gamma$-cover of $Y$. $\blacksquare$
