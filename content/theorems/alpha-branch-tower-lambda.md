---
name: 'The ranges of a generalised tower form a $\lambda$-set'
kind: general
concerns:
  spaces: [cantor-set]
  properties: [pseudonormal]
status: lean
lean: TopologyByExample.Alpha.GeneralizedTower.lambda_codes
---
## Statement

Let $X\subseteq\mathbb N^{\mathbb N}$ be an
[$\aleph_1$-generalised tower](alpha-interval-lower.md).
Identify subsets of $\mathbb N$ with their characteristic functions
in [Cantor space](../spaces/cantor-set/index.md). Then
$Y=\{x[\mathbb N]:x\in X\}$ is a
[$\lambda$-set](psi-branches-pseudonormal.md). Thus each countable
subset of $Y$ is a relative
[$G_\delta$](../glossary/g-delta-and-f-sigma-sets.md).

## Proof

Fix a countable $C\subseteq Y$. The empty set is open, so suppose
$C$ is nonempty. We first find a countable relative $G_\delta$
containing $C$.

*Intervals meeting the given sets.* Each $z\in C$ is infinite,
since members of $X$ are strictly increasing. Let $f_z(k)$ be
the least member of $z$ greater than $k$. Take a
[common eventual bound](bounding-dominating-splitting-numbers.md)
$b$ for the countable family of functions $f_z$. Each $z\in C$
then meets $[k,b(k)+1)$ for all sufficiently large $k$.

*Only countably many points meet infinitely many intervals.*
Apply the [common gaps theorem](alpha-branch-tower-gaps.md) to
$g(k)=b(k)+1$ to obtain an infinite $K\subseteq\mathbb N$ and
a countable $E\subseteq Y$. Let
$$
H=\bigcap_{n\in\mathbb N}
  \bigcup_{\substack{k\in K\\k\ge n}}
  \{z\in Y:z\cap[k,g(k))\ne\emptyset\}.
$$
For fixed $k$ the condition inside the braces is open in $Y$,
since it depends on finitely many coordinates. Thus $H$ is a
relative $G_\delta$. The set $K$ is infinite, so $C\subseteq H$.
Every $z\in Y\setminus E$ misses all sufficiently late intervals
with $k\in K$, whence $H\subseteq E$.

It remains to remove the countably many points of $H\setminus C$.
Intersect $H$ with the open complements in $Y$ of their singletons.
The result is $C$, still a relative $G_\delta$. $\blacksquare$

In particular the [Ψ-space of the branches](../families/psi-spaces/index.md)
of $Y$ is [pseudonormal](psi-branches-pseudonormal.md).
