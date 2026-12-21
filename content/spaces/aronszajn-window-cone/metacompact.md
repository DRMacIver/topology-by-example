---
value: true
status: lean
lean: TopologyByExample.WindowCone.Concrete.metacompact
---
## Proof

Cover $X$ by the open set $Y=\{z:h(z)<1\}$ and the open cylinders
$W_\alpha\times(0,1]$ for $\alpha<\omega_1$. Each point belongs to
at most two of these sets because the windows are disjoint.

The [lower part $Y$ is Lindelöf](weakly-lindelof.md). The cylinders
are products of [second-countable windows](index.md) with $(0,1]$,
so they too are [Lindelöf](../../theorems/second-countable-implies-lindelof.md).
All the pieces are regular as subspaces of a compact Hausdorff space.
Thus they are
[paracompact](../../theorems/regular-lindelof-implies-paracompact.md),
hence [metacompact](../../theorems/paracompact-implies-metacompact.md).

Restrict any open cover of $X$ to each piece and take a point-finite
open refinement there. The resulting sets are open in $X$. Together they
refine the cover, and at each point only the refinements on its at most
two pieces contribute. The refinement is therefore point-finite.
$\blacksquare$
