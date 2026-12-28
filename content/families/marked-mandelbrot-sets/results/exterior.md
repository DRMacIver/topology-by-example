---
name: 'Every nontrivial connected subset lies in the Mandelbrot set'
status: lean
lean: TopologyByExample.subset_mandelbrotSet_of_quadraticSectionLocus
order: 4
---
## Statement

Let $g:\mathbb C\to\mathbb C$ be entire and $L_g=\{c:g(c)\in K_c\}$.
Every connected subset of $L_g$ with at least two points lies in $M$.
In particular this holds for $M_z$, by taking $g(c)=z$.

## Proof

On a small disc $U$ in the exterior of $M$, the filled Julia sets
move by a [holomorphic motion of the plane](../../quadratic-julia-sets/results/ambient-motion.md).
Write $K_b=H_b(K_a)$ for $b\in U$, with $a$ the centre. On a connected
subset of $U\cap L_g$, the continuous map $b\mapsto H_b^{-1}(g(b))$
has values in the [Cantor set](../../quadratic-julia-sets/results/cantor.md)
$K_a$, so it is constant. If the subset has two or more points, its
points are accumulation points. The identity theorem applied to
$g(b)=H_b(w)$ for the constant label $w$ now gives $U\subseteq L_g$.

Thus every exterior point has either a neighbourhood in $L_g$ or one
meeting it in a totally disconnected set. These alternatives define
disjoint open parts of the [connected exterior](../../../spaces/mandelbrot-exterior/connected.md).
The first cannot hold throughout. A continuous choice $g(c)\in K_c$
on a [whole circle of radius greater than two](../../../spaces/quadratic-julia-graph/results/no-section.md)
is impossible.

Finally $L_g$ is closed by continuity and closedness of the graph of
the filled sets. In a locally compact Hausdorff space a totally
disconnected open part has arbitrarily small compact open neighbourhoods,
clopen in the whole space. At an exterior point these neighbourhoods
separate it from every other point of $L_g$. $\blacksquare$
