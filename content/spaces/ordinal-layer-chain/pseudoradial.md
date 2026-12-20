---
value: true
status: lean
lean: TopologyByExample.OrdinalLayerChain.pseudo
---
## Proof

Let $A$ contain every limit of every well-ordered net of its points.
The trace on $K$ has the same property, so it is closed in $K$ by
[pseudoradiality](../ordinal-layers/pseudoradial.md). The trace on
$T$ is closed there because every point has a countable base of
neighbourhoods and ordinary sequences suffice.

If $A$ meets $T$, the constant sequence at a point in $A\cap T$
converges to every point of $K$. Hence $A$ contains all of $K$.
Otherwise $A$ is a closed subset of $K$. In either case $A$ is
closed in $X$. $\blacksquare$
