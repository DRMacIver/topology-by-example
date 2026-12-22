---
name: Preregularity of coherent well-filtered $R_0$ $W$-spaces
kind: implication
hypotheses: [well-filtered, w-space, coherent, r0]
conclusion: r1
status: lean
lean: TopologyByExample.WSpace.preregular
---
## Statement

Every [well-filtered](../properties/well-filtered.md),
[coherent](../properties/coherent.md) [$R_0$](../properties/r0.md)
[$W$-space](../properties/w-space.md) is [$R_1$](../properties/r1.md).

## Proof

Let $x,y$ have no disjoint neighbourhoods. Then $(x,y)$ lies in the
closure of the diagonal. Playing the two neighbourhood strategies in
parallel makes the square a $W$-space, hence
[Fréchet–Urysohn](w-space-implies-frechet-urysohn.md). A sequence
from the diagonal converging to $(x,y)$ gives a single sequence
converging to both $x$ and $y$.

Adjoin $x$ to each tail and take its saturation. Do the same for $y$.
These sets are compact since a convergent sequence together with its
limit is compact and saturation preserves compactness. By coherence
each pair of corresponding sets has compact intersection. These
intersections are saturated, decreasing and nonempty since they contain
the corresponding tails. Well-filteredness gives a common point $z$.

Every open neighbourhood of $x$ contains a tail and hence its saturation
after adjoining $x$, so it contains $z$. The same holds for $y$.
By $R_0$ both $x$ and $y$ are topologically indistinguishable from $z$,
and hence from each other. $\blacksquare$
