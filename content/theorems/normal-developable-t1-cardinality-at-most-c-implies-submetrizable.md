---
name: Normal developable T₁ spaces of size at most the continuum are submetrizable
kind: implication
hypotheses: [normal, developable, t1, cardinality-at-most-c]
conclusion: submetrizable
status: lean
lean: TopologyByExample.ChartDiagonal.small_submetrizable
---
## Statement

Every [normal](../properties/normal.md),
[developable](../properties/developable.md) [T₁](../properties/t1.md)
space of [cardinality at most the continuum](../properties/cardinality-at-most-c.md)
is [submetrizable](../properties/submetrizable.md).

## Proof

We construct a countable family of continuous real functions
separating points. A *network* is a family of subsets such that for
every point $x$ of an open set $U$ there is a member containing $x$
and contained in $U$.

*Discrete closed layers.* In each cover of a development keep just
one chosen member about each point. Stars still form neighbourhood
bases. Apply the [discrete closed refinement construction](developable-implies-subparacompact.md)
to each such cover, keeping the closed cells. This gives countably
many layers $(F_{ni})_{i\in X}$, each discrete and closed, in the
sense that each cell is closed and each point has a neighbourhood
meeting at most one cell of the layer. All the cells together form a
network. Indeed, for $x\in U$ open choose a level whose star at $x$
lies in $U$, then take a cell at that level containing $x$.

*Binary codes.* Choose distinct binary sequences $e_i$ indexed by
$i\in X$. For each layer $n$, digit $k$ and bit $b$, form the union
$B_{nkb}$ of the cells $F_{ni}$ for which $e_i(k)=b$. Any subunion
of a discrete closed family is closed. For distinct $x,y$ choose a
cell $F_{ni}$ containing $x$ and missing $y$, by applying the network
condition to $X\setminus\{y\}$. If $y$ lies in another cell of this
layer, its index $j$ is unique. Choose $k$ where $e_i$ and $e_j$
differ. If $y$ lies in no cell of the layer choose any $k$. Then
$B=B_{nk e_i(k)}$ contains $x$ and misses $y$.

*Separating functions.* For each such $B$ and each layer $m$ take
the closed union $G_{Bm}$ of all cells of layer $m$ disjoint from
$B$. Urysohn's lemma gives a continuous function zero on $B$ and one
on $G_{Bm}$. Since $X\setminus B$ is open, some cell containing $y$
lies in it. For that layer we have $y\in G_{Bm}$. Thus these countably
many functions give a continuous injection into a countable power of
the line, which is metrizable. $\blacksquare$
