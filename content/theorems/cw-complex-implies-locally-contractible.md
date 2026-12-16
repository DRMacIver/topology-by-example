---
name: 'Contractible neighbourhoods in CW complexes'
kind: implication
hypotheses: [cw-complex]
conclusion: locally-contractible
status: lean
lean: TopologyByExample.CWComplexes.Local.localContractible
cross_ids:
  pi-base: [T000884]
---
## Statement

Every CW complex has a neighbourhood base of contractible open sets at each point.

## Proof

Let $c$ lie in an open cell of dimension $n$ and let $U$ be an open
neighbourhood of $c$. In the interior of its characteristic disk choose a
small open ball about the point representing $c$ with image in $U$.
Its image is open in the $n$-skeleton and contracts linearly in cell
coordinates to $c$. Arrange that this contraction is stationary for an
initial interval $[0,a]$ with $a>0$.

Suppose we have such a neighbourhood and contraction on a skeleton.
In each disk attached at the next stage take all nonzero vectors whose
radial projection to the sphere attaches in the chosen neighbourhood and
whose entire outward radial segment maps into $U$. This is relatively
open in the disk by continuity of radial projection and compactness of
the parameter interval. It meets the sphere in precisely the inverse
image of the previous neighbourhood.

Choose $0<b<a$. Wait until $b$, push radially to the sphere during
$[b,a]$, then follow the old contraction. Every point on the outward
segment satisfies the same two conditions, so this stays in the enlarged
neighbourhood. On the sphere the radial motion is stationary, giving
agreement with the old contraction at every time. The new contraction
is stationary on $[0,b]$, allowing the construction to continue.

The union is open by the weak topology. The resulting map to the path
space with the compact-open topology is continuous, since its pullback
to the selected open part of each characteristic disk is continuous and
the disk maps together give a quotient map, also after restriction to an
open subset. Evaluation gives the desired contraction.
$\blacksquare$
