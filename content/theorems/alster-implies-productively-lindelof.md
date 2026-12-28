---
name: Alster spaces are productively Lindelöf
kind: implication
hypotheses: [alster]
conclusion: productively-lindelof
status: lean
lean: TopologyByExample.Alster.productive
---
## Statement

Every [Alster](../properties/alster.md) space is [productively Lindelöf](../properties/productively-lindelof.md).

## Proof

Let $X$ be Alster and $Y$ Lindelöf. Take a proper countably complete
filter on $X\times Y$. By the [Alster filter criterion](alster-filter-criterion.md)
its projection to $X$ has a proper countably complete refinement
containing the neighbourhoods of a compact $K$. Adjoin the inverse images
of this refinement to the original filter. The resulting filter remains
proper and countably complete, since the projection of each original
filter member belongs to the refined projection filter.

Project to $Y$ and choose a cluster point $y$ by
[Lindelöfness](../properties/lindelof.md). Adjoin the inverse images of
the neighbourhoods of $y$. These still generate a proper filter, which we
extend to an ultrafilter. Its projection to $X$ converges to some point of
$K$. Otherwise each point of $K$ would have an open neighbourhood whose
complement belongs to the projected ultrafilter. Finitely many of these
neighbourhoods cover $K$, contradicting the neighbourhood condition.

Thus the ultrafilter converges in both coordinates and hence in the product.
Its limit is a cluster point of the original filter, as required. $\blacksquare$
