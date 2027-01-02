---
name: 'One sequence of tests for the dual of an ultrafilter when $\mathfrak b=\mathfrak d$'
kind: general
status: lean
lean: TopologyByExample.Alpha.RowGraphs.ultra_iff
---
## Statement

Assume equality of the [bounding and dominating numbers](bounding-dominating-splitting-numbers.md)
$\mathfrak b=\mathfrak d$. For an [ultrafilter](../glossary/filter-and-ultrafilter.md)
$p$ on $\mathbb N$, put $D_p=\{E\subseteq\mathbb N\mid E\notin p\}$.

Then $D_p$ is the [family of bounded restrictions](alpha-row-restrictions.md)
$\mathcal B(F)$ of some $F\subseteq\mathbb N^{\mathbb N}$ if and only
if there are infinite sets $Z_\xi\subseteq\mathbb N$ for
$\xi<\mathfrak b$ such that
$$
 \forall A\in p\ \exists\eta<\mathfrak b\ \forall\xi\ge\eta,\quad
 Z_\xi\setminus A\text{ is finite}.
$$

## Proof

By the [chain criterion](alpha-row-chains.md), having this form
is equivalent to admitting [uniform tests](alpha-row-tail-tests.md)
on all $X\in p$.

*From uniform tests to one sequence.* Take
$Z_\xi=Z_{\xi,\mathbb N}$. For $A\in p$ apply the uniform condition
to $\mathbb N\setminus A\in D_p$.

*From one sequence to uniform tests.* For each $X\in p$ let
$\eta(X)$ work for $X$ in the displayed condition. Put
$$
 Z_{\xi,X}=Z_{\max\{\xi,\eta(X)\}}\cap X.
$$
This set is infinite, since the intersection removes only finitely
many points. For $E\in D_p$ take $\eta=\eta(\mathbb N\setminus E)$.
Whenever $\xi\ge\eta$, the index used for $Z_{\xi,X}$ is at least
$\eta$ for every $X$, so $Z_{\xi,X}$ meets $E$ finitely.
$\blacksquare$
