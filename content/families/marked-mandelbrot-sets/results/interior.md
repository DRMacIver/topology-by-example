---
name: 'When the marked locus contains a disc'
status: lean
lean: TopologyByExample.nonempty_interior_markedMandelbrotSet_iff
order: 8
---
## Statement

The marks $z$ for which $\operatorname{int} M_z\ne\varnothing$ form the set
$$
 \bigcup_{c\in\operatorname{int} M} K_c.
$$

## Proof

Any open disc in $M_z$ lies in $M$ by the [connected subset theorem](exterior.md).

Conversely suppose $c\in\operatorname{int}M$ and $z\in K_c$.
The orbit of zero is [attracted to an attracting cycle](../../../spaces/mandelbrot-interior/results/attraction.md).
In particular $(c,0)$ is an interior point of the
[graph of bounded pairs](../../../spaces/filled-quadratic-julia-graph/results/interior.md).
There are two distinct constants $u,v$ and a disc $D$ around $c$
such that, for each $b\in D$, neighbourhoods of both $(b,u)$ and
$(b,v)$ consist of bounded pairs.

If $f_b^n(z)$ equals either constant at any $b\in D$, the same
iterate stays in the interior of the graph for nearby parameters
and $b$ is interior to $M_z$. Otherwise all the functions $b\mapsto
f_b^n(z)$ omit $u$ and $v$ on $D$. Since their values at $c$ are
bounded, Schottky's theorem gives a common bound on a smaller disc.
Again $M_z$ contains a disc. This works in every neighbourhood of $c$. $\blacksquare$
