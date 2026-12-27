---
name: 'Uniform approximation by finite sets'
status: lean
lean: TopologyByExample.tendstoUniformlyOn_quadraticPeriodicPreimages
order: 38
---
## Statement

Let $C\subseteq\mathbb C$ be compact and suppose $K_c=J_c$ for every
$c\in C$. Then the [finite sets](finite-returns.md) $P_{n,1}(c)$ of
points whose $n$th iterate is a fixed point converge to $J_c$ in
Hausdorff distance,
uniformly for $c\in C$.

## Proof

The sets $P_{n,1}(b)$ increase with $n$ and are contained in $K_b$.
At each $c\in C$ their union is dense in $J_c$, by the
[backward orbit argument](lower-semicontinuity.md).
They vary continuously at each finite stage, and the containing
family is [upper semicontinuous](../../filled-quadratic-julia-sets/results/upper-semicontinuity.md).
The [increasing approximation theorem](../../../theorems/increasing-compact-approximation.md)
therefore gives convergence of $P_{n,1}(b)$ to $J_c$ as
$n\to\infty$ and $b\to c$ jointly.

Given $\varepsilon>0$, choose a neighbourhood of each $c\in C$
and a threshold so that $P_{n,1}(b)$ is within $\varepsilon/2$
of $J_c$ on that neighbourhood past the threshold. By
[continuity](continuity.md) we may shrink the neighbourhood so that
$J_b$ too is within $\varepsilon/2$ of $J_c$. Take a finite subcover
and a natural number at least as large as all its thresholds.
The triangle inequality gives the uniform bound. $\blacksquare$
