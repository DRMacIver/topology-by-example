---
name: Noncontractibility
order: 40
status: lean
lean: TopologyByExample.Gao.not_contractibleSpace
references:
  - {source: gao-2024, locator: 'Theorem 1'}
---
## Statement

Gao's space is not contractible.

## Proof

Suppose $H:[0,1]\times X\to X$ is a contraction from the identity to
the constant map with value $p$. Fix a word $x$. The compact image
$H([0,1]\times\{x\})$ has lengths [bounded below](compact-subsets.md),
say by $k$. The words of length at least $k$ form the open set
$U_k=X\setminus K_{k-1}$. Since $H^{-1}(U_k)$ contains
$[0,1]\times\{x\}$, compactness of $[0,1]$ gives an open neighbourhood
$V$ of $x$ with $[0,1]\times V\subseteq H^{-1}(U_k)$.

For each $y\in V$, the path $t\mapsto H(t,y)$ from $y$ to $p$ stays in
$U_k$. Its endpoints therefore
[agree below $k$](paths-above-a-cut.md). Yet $V$ contains
[all sufficiently long words](../hyperconnected.md). For large enough
$m$, the length-$m$ word whose only one is at $-m-1$ lies in $V$, and
$-m-1$ lies below $k$ and below every occupied index of $p$. This word
disagrees with $p$ below $k$, a contradiction. $\blacksquare$
