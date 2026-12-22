---
name: The exact cut positions on two successive chains
kind: general
concerns:
  properties: [artinian, t0, connected, has-closed-point, has-isolated-point, has-cut-point]
status: lean
lean: TopologyByExample.ForkArms.cut_iff
---
## Statement

In the [two-stage chain attachment](artinian-two-stage-chain-attachments.md),
suppose $X$ is connected and has no [cut points](../properties/has-cut-point.md).
Then the cut points of the extension are precisely the $r_{i,0}$
when $m=0$, and there are none when $m=1$.

## Proof

The first attachment $A$ has no cut points, since the
[first two positions](chain-attachment-closed-ends.md) of each
$q$ chain lie below its mark. After deleting one point of the
final space, the surviving part of $A$ is therefore connected.
The second marks have two specialisations $q_{i,2}$ and $q_{i,3}$,
at least one of which survives.

When $m=1$, each remaining $r$ chain retains at least one of
its first two points. This point specialises to both $q_{i,2}$
and $q_{i,3}$, so the chain remains linked to the surviving part
of $A$. Thus the punctured space is connected. The same proof
works when $m=0$ provided the deleted point is not one of the
$r_{i,0}$. Deleting $r_{i,0}$ in that case separates the two
remaining points of its chain from the rest. Every such cut
point is isolated and nonclosed.
