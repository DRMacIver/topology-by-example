---
name: 'A real interval containing all bounded orbits'
status: lean
lean: TopologyByExample.filledJuliaSet_subset_realJuliaBand
order: 26
---
## Statement

Suppose $c\le -2$ is real and put $\beta=(1+\sqrt{1-4c})/2$.
Then $K_c\subseteq[-\beta,\beta]\subset\mathbb R$.

## Proof

Here $\beta\ge2$ is a repelling fixed point, and
$c=\beta-\beta^2\le-\beta$. For $w$ in the stated interval,
$0\le w-c\le\beta^2$, so both preimages are in it. The
[backward orbit](../../quadratic-julia-sets/results/backward-orbits.md)
of $\beta$ is dense in $J_c$. For $c<-2$ the [real trace](../../../spaces/mandelbrot-set/results/real-trace.md)
excludes $c$ from $M$, hence $K_c=J_c$ by the
[Cantor description](shift.md). At $-2$ both are the [interval](interval.md). $\blacksquare$
