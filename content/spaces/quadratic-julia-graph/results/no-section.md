---
name: 'An obstruction to global sections'
status: lean
lean: TopologyByExample.not_exists_section_of_large_circle
order: 8
---
## Statement

Let $G\subseteq\mathcal K$ be any subspace of the
[graph of bounded orbits](../../filled-quadratic-julia-graph/index.md).
If $A\subseteq\mathbb C$ contains $\{|c|=R\}$ for some $R>2$, no
continuous map $s:A\to G$ has first coordinate $c$ at every $c\in A$.
This applies to $\mathcal J$ and $\mathcal K$ over the whole plane.

## Proof

The second coordinate of such a section would give a continuous choice
of bounded orbit on the circle, contradicting the [escape estimate](../../filled-quadratic-julia-graph/results/escape-circle.md). $\blacksquare$
