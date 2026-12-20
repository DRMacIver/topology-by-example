---
value: true
status: lean
lean: TopologyByExample.HomeoGroups.ProductAction.descendingComb_openExtension_interval
---
Write $I=[0,1]$, $C$ for the extended comb and $p$ for the extra point of the
extended interval. The points of $C\times\{p\}$ are precisely those
having a least open neighbourhood. Thus homeomorphisms preserve this
closed layer and the open layer $C\times I$.

In the open layer the hyperconnected slices over $I$ are permuted,
as in the [Stone–Čech cylinder](../stone-cech-extension-cylinder/compact-open-homeo-group.md).
The trajectory in $C$ of a fixed point of a slice lies in a single
orbit. Distinct comparable points of $C$ have least neighbourhoods
of different finite sizes. Each orbit is therefore discrete, so every
trajectory is constant. The action splits and the same rectangle tests
give the product topology. Both factors have topological homeomorphism
groups, since $I$ is compact Hausdorff and $C$ has [finite least
neighbourhoods](../../theorems/locally-finite-implies-compact-open-homeo-group.md). In the latter case finitely many point tests suffice to
fix a least neighbourhood pointwise near the identity, by first keeping
each point inside its own least neighbourhood.

Compact saturated sets have compact traces on both layers. For the open
layer take an ultrafilter containing the trace. Its image in the whole
space has a limit in the given compact set. If that limit is $(x,p)$,
the first projection converges to $x$ and the second projection has a
limit $t$ in $I$ by compactness. Saturation puts $(x,t)$ in the set.
The closed layer is immediate. As for the
[ray with an interval at its tip](../long-ray-interval-tip/compact-open-homeo-group.md),
restriction to the two layers now tests continuity of both operations. $\blacksquare$
