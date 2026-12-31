---
name: 'Fréchet–Urysohn products using $\alpha_3$ and clustering selections'
kind: general
concerns:
  properties: [alpha-3, frechet-urysohn]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.frechet_of_clusters
---
## Statement

Let $X,Y$ be [Fréchet–Urysohn](../properties/frechet-urysohn.md)
spaces with $Y$ satisfying [$\alpha_3$](../properties/alpha-3.md).
Suppose that for every $x$ in an open subset $U$ of $X$ there are
decreasing neighbourhoods $V_n$ of $x$ such that every sequence
$a_n\in V_n$ has a cluster point in $U$. Then $X\times Y$ is
Fréchet–Urysohn.

## Proof

Both factors are strongly Fréchet–Urysohn. For $X$, use
[countable tightness](sequential-implies-countable-tightness.md)
and the [cluster point hypothesis](clustering-selections-strong-fan.md)
to get countable strong fan tightness, then
[strong selection](frechet-urysohn-strong-fan-implies-strongly-frechet-urysohn.md).
For $Y$ use the [consequence of $\alpha_4$](frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md).

Fix $(x,y)\in\overline A$. By the
[fibre argument](sequential-closure-on-a-fibre.md) and the
Fréchet–Urysohn property of $X$ we can take $x_i\to x$ such that
each $(x_i,y)$ is the limit of a sequence in $A$. Since the second
coordinate of these limits is fixed, we can
[collapse the two limits](alpha-3-common-coordinate.md) to a single
sequence in $A$ converging to $(x,y)$. $\blacksquare$
