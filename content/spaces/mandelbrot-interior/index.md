---
name: Interior of the Mandelbrot set
aliases: [Mandelbrot interior, bounded hyperbolic components of the quadratic family]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.MandelbrotInterior.nonempty}
lean:
  type: TopologyByExample.MandelbrotInterior
  module: TopologyByExample.Spaces.MandelbrotInterior
forms:
  subject: the interior of the Mandelbrot set
---
## Definition

For $c\in\mathbb C$ put $f_c(z)=z^2+c$. Let $M$ be the
[Mandelbrot set](../mandelbrot-set/index.md) of parameters with bounded orbit of $0$.
The **interior of the Mandelbrot set** is the open subspace $U$ of the plane
consisting of all $c$ such that $B(c,\varepsilon)\subseteq M$ for some $\varepsilon>0$.

A *centre* is a parameter for which $f_c^p(0)=0$ for some positive integer $p$.
Its *period* is the least such $p$. A periodic orbit through $z$ of period $p$
has *multiplier* $(f_c^p)'(z)$. It is *attracting* if its multiplier has modulus
less than one.

## Description

The parameters in $U$ are [exactly those with an attracting cycle](results/attraction.md).
Each component has [one centre](results/unique-centre.md). The components of $0$ and
$-1$ are the [main cardioid](results/cardioid.md) and a
[round disc](results/period-two.md), respectively.
Topologically $U$ is a [countably infinite disjoint union of planes](results/planes.md).
On each component boundary [return multipliers](results/multipliers.md)
give a circle coordinate, and the [Cremer parameters](results/cremer.md) are residual.
The component closures [meet at most once in pairs](results/contact.md).
Only [finitely many](results/diameters.md) exceed any prescribed positive diameter.
On each component boundary the [parabolic parameters are dense](results/parabolic.md),
and every open arc contains a [Cantor set of transcendental Cremer parameters](results/cantor-cremer.md).
On each component the Julia dynamics are [quasiconformally conjugate](results/conjugacy.md).
The open cardioid [fails bounded turning](results/bounded-turning.md) in the plane metric.
