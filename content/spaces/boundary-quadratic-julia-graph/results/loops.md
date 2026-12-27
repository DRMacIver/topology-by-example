---
name: 'Small loops over every boundary parameter'
status: lean
lean: TopologyByExample.overMandelbrotBoundary.exists_small_separated_loops
order: 4
---
## Statement

Fix $c\in B$ and a relation $R$ containing the Julia graph. Write
$Y=R\cap(B\times\mathbb C)$. For a dense set of $z\in J_c$ the following
holds at $p=(c,z)$. Each neighbourhood of $p$ in $Y$ contains loops at
$p$, one for each binary sequence. For any two distinct sequences some
homomorphism $\pi_1(Y,p)^{\rm ab}\to\mathbb Z$ distinguishes their
classes.

## Proof

In every open set meeting $J_c$ there is a Julia point
$s(c)$ that [continues holomorphically](../../quadratic-julia-graph/results/sections.md)
as a Julia point for all nearby parameters. Restrict
$b\mapsto (b,s(b))$ to the nearby points of $B$. This is a local
section of $Y\to B$. Now [lift](../../../theorems/local-section-loops.md)
the [small loops of $B$](../../mandelbrot-boundary/results/small-loops.md)
through this section. $\blacksquare$
