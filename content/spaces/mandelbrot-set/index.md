---
name: Mandelbrot set
aliases: [quadratic connectedness locus]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.MandelbrotSet.nonempty}
lean:
  type: TopologyByExample.MandelbrotSet
  module: TopologyByExample.Spaces.MandelbrotSet
forms:
  subject: the Mandelbrot set
references:
  - {source: jaswal-mandelbrot-locally-connected, locator: 'whole preprint', note: 'Preprint with the original argument for local connectivity; not checked directly'}
  - {source: mlc-audit, locator: 'F 1.1 and F 4.3', note: 'The case division for local connectivity in the audit of Manvir Jaswal’s papers'}
  - {source: kurik-mandelbrot, locator: 'Main, Shrink, LyTop2 and BdE', note: 'Tuning estimates, puzzle results and the wave argument for bounded satellite type'}
---
## Definition

For $c\in\mathbb C$ put $f_c(z)=z^2+c$. Write $f_c^n$ for its $n$-fold iterate, with
$f_c^0$ the identity. The *critical orbit* starts at $0$, the unique zero of $f_c'$.
The **Mandelbrot set** is
$$
M=\{c\in\mathbb C:\sup_{n\ge0}|f_c^n(0)|<\infty\}
$$
with the subspace topology of the complex plane.

## Description

The [real trace](results/real-trace.md) of $M$ is $[-2,1/4]$. The whole set is
[compact](compact.md), [connected](connected.md) and [locally connected](locally-connected.md).
One can [retract the plane onto it](results/retraction.md) with connected fibres.
In particular $M$ is [contractible](contractible.md) and has the
[fixed point property](fixed-point-property.md).

The [interior](../mandelbrot-interior/index.md) has countably infinitely many components.
A single [exterior](../mandelbrot-exterior/index.md) coordinate gives access to every point
of the [boundary](../mandelbrot-boundary/index.md). The number of directions of approach
along [external rays](../mandelbrot-boundary/results/rays.md) detects precisely
[which boundary points disconnect $M$](../mandelbrot-boundary/results/accesses.md).
The parameters giving a locally connected Julia set have
[closure exactly $M$](results/julia-connectivity.md).
The only [rational parameters with finite critical orbit](results/rational-parameters.md)
are $-2,-1,0$.
The cusp shows that $M$ [fails bounded turning](results/bounded-turning.md).
One can [choose a fixed point continuously](results/right-fixed-point.md)
on the Julia sets over all of $M$.
The fixed point gives a [section over every subset of $M$](../quadratic-julia-graph/results/parameter-retracts.md)
in both the Julia graph and the filled Julia graph.
The [marked Mandelbrot sets](../../families/marked-mandelbrot-sets/index.md)
replace the starting point zero by $z$. As $z\to0$ they
[converge to $M$](../../families/marked-mandelbrot-sets/results/critical-limit.md)
in Hausdorff distance even though every nonzero mark gives a
disconnected space. The point zero is also the
[only point common to all the filled Julia sets over $M$](results/common-points.md).
