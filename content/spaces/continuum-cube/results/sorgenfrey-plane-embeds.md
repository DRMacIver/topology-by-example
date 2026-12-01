---
name: The Sorgenfrey plane embeds in the continuum cube
status: lean
lean: TopologyByExample.ContinuumCube.exists_isEmbedding_sorgenfreyPlane
---
## Statement

The Sorgenfrey plane admits a topological embedding into $I^I$.

## Proof

For a point $x$ of the Sorgenfrey line, define a function $F_x$ on $\mathbb R$
by $F_x(a)=1$ if $a\leq x$ and $F_x(a)=0$ otherwise. Each coordinate is continuous,
because the ray $[a,\infty)$ is clopen in the Sorgenfrey line.

The map $x\mapsto F_x$ is injective. It also induces the Sorgenfrey topology:
the conditions $F_x(a)>1/2$ and $F_x(b)<1/2$ together say precisely
$a\leq x<b$. Thus every basic half-open interval is the inverse image of an
open set in the function space.

Apply this embedding to both coordinates of the Sorgenfrey plane. The target
is a product of copies of $I$ indexed by two disjoint copies of $\mathbb R$.
Their union has cardinality $\mathfrak c$, so reindexing gives an embedding into
$I^I$. $\blacksquare$
