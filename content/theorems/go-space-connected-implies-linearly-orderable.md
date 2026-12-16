---
name: 'Connected GO-spaces are linearly orderable'
kind: implication
hypotheses: [go-space, connected]
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.orderable_of_connected
cross_ids:
  pi-base: [T000131]
---
## Statement

Every connected GO-space is linearly orderable.

## Proof

The strict rays are open. Indeed, at a point below $a$ choose a
convex neighbourhood missing $a$, using $T_1$. It lies entirely below
$a$. The same argument works above $a$.

Let $V$ be a convex neighbourhood of $x$. If there are points below
$x$, then $V$ contains one of them. Otherwise $[x,\infty)$ would be
open, since it contains $V$ and the open ray above $x$. This would
give a proper nonempty clopen set. Similarly $V$ contains a point
above $x$ unless $x$ is greatest. The strict rays determined by these
points, omitting any bound that does not exist, cut out an order
neighbourhood of $x$ inside $V$. Thus the original topology agrees
with the order topology.
$\blacksquare$
