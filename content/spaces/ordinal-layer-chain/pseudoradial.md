---
value: true
status: lean
lean: TopologyByExample.OrdinalLayerChain.pseudo
---
## Proof

Let $A$ contain every limit of every well-ordered net of its points.
The trace on $K$ has the same property, so it is closed in $K$ by
[pseudoradiality of the ordinal layers](../ordinal-layers/pseudoradial.md).
Indeed $K$ is open, so adjoining its complement to a radially closed
subset of $K$ gives a radially closed set in the ordinal layers. Any net
converging into $K$ is eventually there. The trace on
$T$ is closed there because every point has a countable base of
neighbourhoods and ordinary sequences suffice.

If $A$ meets $T$, the constant sequence at a point in $A\cap T$
converges to every point of $K$. Hence $A$ contains all of $K$.
Otherwise $A$ is a closed subset of $K$. In either case $A$ is
closed in $X$. $\blacksquare$
