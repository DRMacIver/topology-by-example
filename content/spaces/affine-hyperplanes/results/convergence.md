---
name: A sequence converging to every point of a line
order: 1
status: lean
lean: TopologyByExample.AffineHyperplanes.tendsto_seq
---
## Statement

Let $e_i$ denote the $i$th unit vector, indexing from zero. In the
[space](../index.md), the sequence $x_n=n e_0+e_{n+1}$ converges to
$t e_0$ for every $t\in\mathbb R$.

## Proof

Suppose $f$ is an affine function of finitely many coordinates with
$f(t e_0)\ne 0$. The affine function $s\mapsto f(s e_0)$ on the line
is therefore nonzero except at possibly one point. For all sufficiently
large $n$, the coordinate $n+1$ plays no role in $f$, so
$f(x_n)=f(n e_0)\ne 0$ eventually. Thus the sequence eventually lies
in every subbasic neighbourhood of $t e_0$. $\blacksquare$
