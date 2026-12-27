---
name: 'Uniform landing of external rays'
status: lean
lean: TopologyByExample.uniform_landing_mandelbrotExteriorMap
order: 6
---
## Statement

For the [exterior coordinate](../../mandelbrot-exterior/results/chart.md) $\Phi$, the limit
$$
\gamma(u)=\lim_{t\downarrow1}\Phi(tu),\qquad |u|=1,
$$
is uniform in $u$ and gives a continuous map of $S^1$ onto $B$.
The *external ray* in direction $u$ is the curve $t\mapsto\Phi(tu)$ for $t>1$.
Its landing point is $\gamma(u)$.

## Proof

The omitted set $M$ is [compact](../../mandelbrot-set/compact.md),
[connected](../../mandelbrot-set/connected.md) and
[locally connected](../../mandelbrot-set/locally-connected.md). The boundary extension
theorem for conformal maps of complementary domains of locally connected plane
continua extends $\Phi$ continuously to $|w|\ge1$. The extension is uniformly
continuous on $1\le |w|\le2$, giving uniform radial convergence.

A value on the unit circle is a limit of exterior points. It cannot be exterior,
by continuity of the inverse there. Conversely, approach any $b\in B$ by exterior
points. Their inverse coordinates are bounded since $\Phi$ tends to infinity at
infinity. A convergent subsequence must tend to a point on the unit circle mapping
to $b$. $\blacksquare$
