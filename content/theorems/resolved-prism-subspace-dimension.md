---
name: 'Subspaces of a Luzin resolution have dimension at most three'
kind: general
concerns:
  properties: [completely-normal, hereditarily-lindelof, finite-dimensional, countable-dimensional]
status: lean
lean: TopologyByExample.LuzinResolution.Thin.subspace_dimensions
---
## Statement

Suppose the sites $E\subseteq[-1,1]$ satisfy the
[Luzin condition](luzin-resolution-sites.md).
Every subspace of the [resolved prism](resolved-prism.md) $X_E$
has [covering dimension](../properties/finite-dimensional.md)
at most three. Every subspace containing all the points with $v>0$
has dimension exactly three.

## Proof

The resolution is compact and
[perfectly normal](resolved-prism-perfect-normality.md).
It is therefore completely normal and
[hereditarily Lindelöf](lindelof-perfectly-normal-implies-hereditarily-lindelof.md).
Each subspace $Y$ is completely normal. Intersect $Y$ with the
[four zero-dimensional pieces](resolved-prism-zero-dimensional-cover.md)
of the resolution. These intersections are Lindelöf and
zero-dimensional. The
[dimension bound for completely normal spaces](dimension-completely-normal-zero-dimensional-cover.md)
now gives $\dim Y\le3$.

If $Y$ contains all positive heights, it contains the closed slab
$v\ge1/2$. This is a three-cube by the coordinates $t,u/v,v$,
since the equations determine every $z_x$ continuously there.
The cube has [dimension three](resolved-prism-products-dimension.md),
and [closed subspaces inherit dimension bounds](closed-subspace-covering-dimension.md).
Hence $\dim Y\ge3$. $\blacksquare$
