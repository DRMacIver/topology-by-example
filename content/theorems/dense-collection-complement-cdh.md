---
name: The complement of a dense collection is countable dense homogeneous
kind: general
concerns:
  spaces: [hilbert-cube]
  properties: [compact, countable-dense-homogeneous]
status: lean
lean: TopologyByExample.Unknot.DenseFamily.countableDenseHomogeneous
references:
  - {source: van-mill-2008-rigid-open, locator: '§3, after Proposition 3.1', note: 'The case of copies of the Hilbert cube.'}
---
## Statement

Let $K$ be compact and $\mathcal F$ a
[$K$-dense collection](hilbert-cube-dense-collections.md)
in the [Hilbert cube](../spaces/hilbert-cube/index.md) $Q$. Then
$Y=Q\setminus\bigcup\mathcal F$ is
[countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

Each member is closed with empty interior, since near-identity maps
avoiding it can send any point arbitrarily close to itself. By the Baire
category theorem $Y$ is dense in $Q$. Thus any two countable dense
subsets $D,E$ of $Y$ are dense in $Q$.

Use the [matching construction](hilbert-cube-dense-collections.md) for
$\mathcal F$ on both sides. Include the singletons of $D$ among the
source pieces and the singletons of $E$ among the target pieces, marking
them separately. They are Z-sets, since changing a sufficiently late
coordinate to a constant can avoid any given point. They are disjoint
from all the original pieces on their respective sides.

Match each original piece to an original piece as before. At a marked
piece, the parameter space is a singleton, so approximating a map by an
embedding onto a marked target is just approximating a point by a member
of $E$, or by a member of $D$ in the reverse direction. The relative
unknotting step still fixes all earlier matches. The limit preserves the
union of the original pieces and takes $D$ onto $E$. Its restriction to
$Y$ gives the required homeomorphism. $\blacksquare$
