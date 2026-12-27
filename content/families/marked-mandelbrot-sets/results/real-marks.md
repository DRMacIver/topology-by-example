---
name: 'The exact Cantor threshold for real marks'
status: lean
lean: TopologyByExample.homeomorph_cantor_markedMandelbrotSet_ofReal_iff
order: 12
---
## Statement

For real $x$, the set $M_x$ is a Cantor space exactly when $|x|\ge2$.

## Proof

The [large mark theorem](large.md) gives the first direction.
Suppose $|x|<2$. The [real trace](real-interval.md) contains an interval
$[-2,-2+\delta]$ for some $\delta>0$, so already $M_x$ is not totally
disconnected.

In fact the interior accumulates at $-2$ in this case.
For every $k\ge0$ there is a
[real centre](../../../spaces/mandelbrot-interior/results/real-centres.md) of
period $k+2$ in $(-2,-2+2^{-k}]$. All sufficiently late centres are in
$M_x\cap\operatorname{int}M$. By the [interior argument](interior.md)
each of these is in the closure of $\operatorname{int}M_x$.
The conclusion follows by closedness. $\blacksquare$
