---
name: Double cofinite-point extension
arity: 1
lean: "TopologyByExample.CofinitePoint (TopologyByExample.CofinitePoint {arg1})"
notation: 'E_2({arg1})'
phrase: "the double cofinite-point extension of {arg1}"
---
## Definition

The **double cofinite-point extension** $E_2(X)$ of a space $X$ is the
result of applying the [cofinite-point extension](cofinite-point.md)
twice.

Equivalently, adjoin two distinct new points $p$ and $q$. A subset is
open if its trace on $X$ is open and it has finite complement whenever
it contains either of the added points. Indeed, for a set containing
$p$, testing cofiniteness before or after adjoining $q$ is equivalent,
and a set containing $q$ must itself be cofinite.

## Notes

The two added points can always be interchanged by a homeomorphism.
For a noncompact T₁ space $X$ the
[homeomorphisms of the extension](../theorems/double-cofinite-point-symmetry.md)
act independently on $X$ and on the pair of added points.
