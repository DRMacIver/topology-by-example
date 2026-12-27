---
name: Incompatible branches of the logarithm on a product
kind: general
concerns:
  properties: [compact, connected]
status: lean
lean: TopologyByExample.ProductWinding.no_turn
---
## Statement

Let $X$ and $Y$ be connected spaces with $Y$ compact. Let
$f:X\times Y\to\mathbb C\setminus\{0\}$ be continuous. Choose
$a\in X$ and $b,c\in Y$ with
$\operatorname{Im}f(a,b)<0<\operatorname{Im}f(a,c)$.

Suppose $f$ avoids the nonnegative real axis on $\{a\}\times Y$
and the nonpositive real axis on $X\times\{b\}$. No connected
subset of $X\times Y$ containing both $(a,b)$ and $(a,c)$ can
have its image under $f$ disjoint from the nonpositive real axis.

## Proof

Write $\operatorname{Log}$ for the principal logarithm. Use
$\operatorname{Log}(-f)+\pi i$ on the first section and
$\operatorname{Log} f$ on the second. Since both sections have
continuous logarithms, there is a
[continuous logarithm on the product](continuous-logarithms-on-products.md).

Suppose $S$ is such a connected subset. On either $\{a\}\times Y$
or $S$ the global logarithm differs from the chosen continuous
branch by a constant in $2\pi i\mathbb Z$, taking the principal
branch on $S$. Thus the difference of the two branches must be
the same at the two common points. But
$\operatorname{Log}(-f)+\pi i-\operatorname{Log} f$ is $2\pi i$
at $(a,b)$ and $0$ at $(a,c)$. $\blacksquare$
