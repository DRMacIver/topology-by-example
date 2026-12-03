---
name: An uncountable section of a dense G-delta set
kind: general
status: lean
lean: TopologyByExample.BaireSections.exists_uncountable_section
---
## Statement

Let $X$ and $Y$ be nonempty Baire spaces. Suppose that $Y$ is
second countable, $T_1$, and has no isolated points. If
$S\subseteq X\times Y$ is a dense $G_\delta$ set, then some
section $S_x=\{y\in Y:(x,y)\in S\}$ is uncountable.

## Proof

The coordinates with dense section form a
[dense subset of $X$](dense-gdelta-product-sections.md).
Since $X$ is nonempty, choose one such coordinate $x$.
The map $y\mapsto(x,y)$ is continuous, so $S_x$ is a
$G_\delta$ set in $Y$. It is
[uncountable](dense-gdelta-uncountable.md), since $Y$ is a
nonempty Baire $T_1$ space without isolated points.
$\blacksquare$
