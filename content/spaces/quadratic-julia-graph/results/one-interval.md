---
name: 'One interval joins all the exterior fibres'
status: lean
lean: TopologyByExample.isPathConnected_juliaGraph_insert_neg_two
order: 10
---
## Statement

The subspace of $\mathcal J$ over
$(\mathbb C\setminus M)\cup\{-2\}$ is nonempty and path connected.

## Proof

Each exterior point can [reach the fibre over $-3$](exterior-paths.md).
Write its endpoint as $(-3,\pi_{-3}(s))$ in [sign coordinates](../../../families/quadratic-julia-sets/results/real-homeomorphism.md).
The path $b\mapsto(b,\pi_b(s))$ with $-3\le b\le-2$ is
[continuous through the endpoint](../../../families/quadratic-julia-sets/results/sign-coding.md).
It stays over the [exterior](../../mandelbrot-set/results/real-trace.md)
until the last parameter. The remaining fibre is the
[interval](../../../families/quadratic-julia-sets/results/interval.md)
$\{-2\}\times[-2,2]$, within which one can reach $(-2,0)$. $\blacksquare$
