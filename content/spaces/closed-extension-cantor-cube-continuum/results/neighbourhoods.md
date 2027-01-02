---
name: 'Only the added point satisfies either transversal dichotomy'
status: lean
lean: TopologyByExample.CantorCubeContinuum.closed_neighbourhoods
order: 2
---
## Statement

Let $z\in C^+$ and let $U$ be a neighbourhood of $z$. The
[full transversal dichotomy](../../../properties/full-transversal-dichotomy.md)
holds at $z$ in the subspace $U$ if and only if $z=p$. The same
equivalence holds for the
[partial transversal dichotomy](../../../properties/partial-transversal-dichotomy.md).

## Proof

*At the added point.* The singleton $\{p\}$ is open in every
neighbourhood of $p$. No infinite set converges to $p$ there,
so both dichotomies hold.

*At a point of $C$.* The cube $C$ is
[homogeneous](../../../properties/homogeneous.md). To send $x$ to $y$,
interchange $0$ and $1$ at just the coordinates where $x$ and $y$
differ. This product of homeomorphisms is a homeomorphism of $C$.

There are $\mathfrak c$ discrete two-point factors, and the
[bounding number is at most $\mathfrak c$](../../../theorems/bounding-dominating-splitting-numbers.md).
The [large product theorem](../../../theorems/transversal-grid-product.md)
therefore gives failure of both dichotomies on $C$. By the
[one-point test for homogeneous spaces](../../../theorems/transversal-homogeneous-point.md),
both fail at $z$ in $C$.

Apply the [subspace test at $z$](../../../theorems/transversal-subspace-at.md)
twice. The [copy of $C$](../../../theorems/closed-extension-closed-subspace.md)
misses only $p$, so both dichotomies fail at $z$ in $C^+$.
Since $U$ is a neighbourhood of $z$, both fail there too.
$\blacksquare$
