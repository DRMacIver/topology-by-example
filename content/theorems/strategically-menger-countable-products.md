---
name: Countable products of strategically Menger spaces are Lindelöf
kind: general
concerns: {properties: [strategically-menger, lindelof]}
status: lean
lean: TopologyByExample.lindelof_pi_nat_of_strategicallyMenger
---
## Statement

Let $X_n$ be [strategically Menger](../properties/strategically-menger.md)
for each $n\in\mathbb N$. Then $\prod_n X_n$ is [Lindelöf](../properties/lindelof.md).

## Proof

Start with a proper countably complete filter on the product. Treat the
coordinates in turn. At coordinate $n$, project the current filter to
$X_n$ and [refine the image](strategically-menger-refine-filter.md)
so that every open cover has a finite part whose union belongs to the
refinement. Adjoin the inverse images of all sets of this refinement
to the current filter. The filter generated is countably complete since
both filters are. It is proper since the projection of each old filter
member belongs to the image filter and hence meets every member of its
refinement.

The union of the successive filters is a proper filter, so extend it to
an ultrafilter. Its projection to $X_n$ converges for every $n$. Otherwise
each point of $X_n$ would have an open neighbourhood outside the projected
ultrafilter. These neighbourhoods would cover $X_n$ but no finite union
of them could belong to the projected ultrafilter.

Choosing a limit in each coordinate gives a limit of the ultrafilter,
hence a cluster point of the original filter. This proves Lindelöfness.
$\blacksquare$
