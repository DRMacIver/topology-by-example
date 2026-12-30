---
name: 'Duplication in compact open patches over a countably compact second countable $G_\delta$ space gives a countably metacompact space under the common closure condition'
kind: general
concerns:
  properties: [countably-metacompact, countably-compact, second-countable, gdelta-space]
status: lean
lean: TopologyByExample.BoundaryGerms.Attachment.countably_metacompact
---
## Statement

In the [construction by compact open patches](compact-open-patch-duplication.md),
suppose the Hausdorff space $M$ is
[countably compact](../properties/countably-compact.md),
[second countable](../properties/second-countable.md) and a
[$G_\delta$ space](../properties/gdelta-space.md).
If $i:P\to M$ satisfies the
[common closure condition](common-closure-countable-intersections.md),
then the enlarged space $X$ is
[countably metacompact](../properties/countably-metacompact.md).

## Proof

Every point has a Hausdorff open neighbourhood, so $X$ is
$T_1$. Apply the [countably compact subset criterion](countably-compact-core-common-closure.md)
to the projection $\pi:X\to M$, the ordinary copy of $M$ and
the embedding $e$ of the extra labels. The fibres have at most
two points and $\pi\circ e=i$. $\blacksquare$
