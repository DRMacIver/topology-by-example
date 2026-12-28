---
name: 'Critical orbits ending at a fixed point'
status: lean
lean: TopologyByExample.closure_quadraticFixedLanding
order: 4
---
## Statement

Let $D$ consist of the nonzero parameters $c$ for which some iterate $f_c^n(0)$
is fixed by $f_c$. Then $\overline D=B$.

## Proof

*The inclusion $\overline D\subseteq B$.* The critical orbit is finite, and $0$
cannot be periodic since $c\ne0$ and the orbit ends at a fixed point. For a quadratic
with strictly preperiodic critical point every periodic cycle is repelling, by the
expansion theorem for postcritically finite maps. Hence $c$ is in $M$ and has no
attracting cycle. The [interior criterion](../../mandelbrot-interior/results/attraction.md)
puts it on the closed boundary.

*Density.* At $b\in B$ other than $1/4$, the equation $a^2-a+c=0$ has a holomorphic
branch $a(c)$ on a small disc. Avoid $0$ there, so $a(c)$ and $-a(c)$ are distinct.
If the disc missed $D$, the iterates $f_c^n(0)$ would omit both targets, since
both map to the fixed point $a(c)$. An affine change sending the targets to $0$ and
$1$ gives holomorphic functions omitting these values, uniformly bounded at $b$.
Schottky's theorem again gives bounded critical orbits throughout a smaller disc,
a contradiction. The remaining point $1/4$ is a limit of other boundary points
by [perfection](perfect.md). $\blacksquare$
