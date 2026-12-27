---
name: 'A retraction with connected fibres'
status: lean
lean: TopologyByExample.MandelbrotSet.exists_monotoneRetraction
order: 5
---
## Statement

There is a continuous map $r:\mathbb C\to M$ that fixes $M$ pointwise and has connected fibres.

## Proof

Keep every point of $M$ fixed. In the [exterior coordinate](../../mandelbrot-exterior/results/chart.md)
put $r(\Phi(tu))=\gamma(u)$ for $t>1$ and $|u|=1$, where $\gamma$ is the
[landing map](../../mandelbrot-boundary/results/rays.md). This is continuous on the exterior.
If exterior points converge to $p\in M$, their coordinate radii are bounded since
$\Phi$ tends to infinity at infinity. Every cluster point of the coordinates lies on the
unit circle, since a larger radius would give an exterior limit. By continuous extension
its image is $p$. Thus all the corresponding landing points tend to $p$.

Each fibre is a point together with all the rays landing there. Adjoining the landing
point to each such ray gives connected sets with that point in common. $\blacksquare$
