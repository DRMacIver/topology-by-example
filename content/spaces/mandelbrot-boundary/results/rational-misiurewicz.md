---
name: 'The space of Misiurewicz parameters'
status: lean
lean: TopologyByExample.homeomorph_rat_quadraticMisiurewiczSet
order: 50
---
## Statement

The parameters for which $0$ is strictly preperiodic, meaning its orbit
is finite but $0$ is not periodic, form a subspace of the plane
homeomorphic to $\mathbb Q$.

## Proof

All such parameters belong to $M$. The expansion theorem for
postcritically finite quadratics with strictly preperiodic critical
point gives repulsion of all cycles. Hence these parameters lie on
$B$ by the [interior criterion](../../mandelbrot-interior/results/attraction.md).
They include the [dense set of nonzero parameters where the orbit
ends at a fixed point](fixed-landing.md).

They form a countable set, since for each $m<n$ the equation
$f_c^m(0)=f_c^n(0)$ is polynomial in $c$ with finitely many solutions.
Indeed $f_c^n(0)$ is monic of degree $2^{n-1}$ for $n\ge1$.
The [boundary is perfect](perfect.md), so apply the
[countable subspace criterion](../../../theorems/countable-perfect-closure.md). $\blacksquare$
