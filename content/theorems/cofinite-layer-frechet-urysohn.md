---
name: 'A cofinite layer extension is Fréchet–Urysohn if and only if the original space is'
kind: transfer
operator: cofinite-layer
rule: iff-all
property: frechet-urysohn
status: lean
lean: TopologyByExample.CofiniteLayer.frechetUrysohnSpace_iff
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) $L(X)$ is
[Fréchet–Urysohn](../properties/frechet-urysohn.md) if and only if $X$ is Fréchet–Urysohn.

## Proof

*From $X$ to $L(X)$.* Suppose $X$ is Fréchet–Urysohn and
$z\in\overline S$ in $L(X)$. If $S$ contains infinitely many added
points, a sequence of distinct such points
[converges to every point](cofinite-layer-unique-sequential-limits.md).
Otherwise $S\setminus X$ is finite and closed, and $X$ is closed. Thus
$z$ is either in $S\setminus X$, when a constant sequence suffices,
or in the closure of $S\cap X$ in $X$. In the latter case choose a
sequence in $S\cap X$ converging to $z$ in $X$ and hence in $L(X)$.

*From $L(X)$ to $X$.* Given $S\subseteq X$ and $x$ in its closure in
$X$, the point $x$ belongs to its closure in $L(X)$. A sequence from
$S$ converging to $x$ in the extension also converges to $x$ in $X$. $\blacksquare$
