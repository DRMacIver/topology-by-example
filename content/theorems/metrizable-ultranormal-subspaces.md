---
name: "A family of ultranormal subspaces of a metrizable space"
kind: general
concerns: {properties: [metrizable, ultranormal]}
status: lean
lean: TopologyByExample.ultranormal_subspaces_of_metrizableSpace
---
## Statement

Every [metrizable](../properties/metrizable.md) space $X$ has
a family $(Y_t)_{t>0}$ of [ultranormal](../properties/ultranormal.md)
subspaces indexed by the positive real numbers, such that each
$x\in X$ belongs to all but countably many $Y_t$.

## Proof

Choose a compatible metric and a
[σ-locally finite base](metrizable-implies-sigma-locally-finite-base.md)
$\bigcup_n\mathcal B_n$ with each $\mathcal B_n$ locally finite.
For $U$ in the base let $f_U(x)=d(x,X\setminus U)$, using the
constant function $1$ if $U=X$. These continuous functions are
positive exactly on their respective basic sets. For $t>0$ let
$$
Y_t=\{x\in X: k f_U(x)\ne t\ \text{for all basic }U
\text{ and all integers }k\ge1\}.
$$
Each $x$ belongs to only finitely many members of each
$\mathcal B_n$. Thus only countably many positive $t$ can be
excluded at $x$.

For fixed $t$, the subsets $\{x\in Y_t:k f_U(x)>t\}$ are
clopen in $Y_t$, since equality is excluded. Each lies in $U$,
and for any $x\in U\cap Y_t$ we can choose $k$ large enough to
include $x$. This gives a base, locally finite for each fixed
pair $(n,k)$ with $U\in\mathcal B_n$. The
[clopen base criterion](sigma-locally-finite-clopen-base-ultranormal.md)
proves ultranormality of $Y_t$. $\blacksquare$
