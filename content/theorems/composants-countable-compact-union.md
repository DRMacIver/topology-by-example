---
name: Composants are countable unions of proper compact connected sets
kind: general
status: lean
lean: TopologyByExample.composant_eq_iUnion
references:
- source: nadler-continuum-theory
  locator: 11.14–11.15, pp. 203–204
---
## Statement

In a compact second countable Hausdorff space, each
[composant](composants-dense.md) is a countable union of proper compact
connected sets, with empty sets allowed among the terms. In particular,
it is $\sigma$-compact and $F_\sigma$.

## Proof

Fix a countable basis $\mathcal B$ of nonempty open sets and a point
$x\in X$. For $U\in\mathcal B$, let $K_U$ be the component of $x$ in
$X\setminus U$ when $x\notin U$, and put $K_U=\emptyset$ otherwise.
Each $K_U$ is compact and connected and misses $U$, so it is proper.
Every nonempty $K_U$ is contained in $C(x)$.

Conversely, let $K$ be any proper subcontinuum containing $x$. Its
nonempty open complement contains some $U\in\mathcal B$. Then
$K\subseteq X\setminus U$, and connectedness places $K$ inside $K_U$.
It follows that $C(x)=\bigcup_{U\in\mathcal B}K_U$. Since compact
subsets of a Hausdorff space are closed, this also proves the
$F_\sigma$ assertion. $\blacksquare$
