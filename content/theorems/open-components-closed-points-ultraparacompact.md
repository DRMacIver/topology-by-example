---
name: 'A disjoint refinement by components in strongly zero-dimensional spaces with closed compact neighbourhoods'
kind: implication
hypotheses: [strongly-zero-dimensional, t0, locally-relatively-compact, collectionwise-hausdorff, open-components]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.ClosedPointRetraction.cwh_open
---
## Statement

A [strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space with
[open components](../properties/open-components.md) that is
[locally relatively compact](../properties/locally-relatively-compact.md)
is [ultraparacompact](../properties/ultraparacompact.md).
In fact its components refine every open cover.

## Proof

There is a [continuous retraction onto the closed points](t0-collectionwise-hausdorff-locally-relatively-compact-connected-locally-connected-implies-sigma-connected.md)
$r:X\to P$ with $r(x)\in\overline{\{x\}}$. Each closed point has a
compact neighbourhood whose image under $r$ is a compact neighbourhood
in $P$. Hence $P$ is locally compact Hausdorff, so real continuous
functions separate its points.

Every real continuous function on $X$ is constant on connected sets.
Indeed, its fibres at two distinct values are disjoint zero sets and
are separated by a clopen set. Applying this to functions pulled back
from $P$ shows that $r$ is constant on each component. Conversely
$x$ and $r(x)$ form a connected pair, so the fibres are exactly the
components. They are open, and any open set containing $p\in P$
contains the whole fibre over $p$. $\blacksquare$
