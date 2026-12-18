---
name: GO-spaces have torsion-free fundamental groups
kind: implication
hypotheses: [go-space]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.LocalHomotopy.torsionFree_of_go
---
## Statement

Every [GO-space](../properties/go-space.md) has
[torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Let $p$ be a loop based at $x$ in a GO-space $X$. Its image $K$ is compact.
The restricted order still gives a convex neighbourhood base at every point
of $K$, so $K$ is a [compact GO-space](compact-go-space-implies-linearly-orderable.md)
and hence linearly orderable.

A loop in a linearly ordered space contracts fixing its basepoint $x$.
Indeed, its compact image has a least point $a$ and a greatest point $b$.
Choose paths from $a$ and $b$ to $x$ in the image and call their values
at time $t$ respectively $u(t)$ and $v(t)$. At time $t$ clamp each value
of the loop to the interval
$[\min(u(t),x),\max(v(t),x)]$ by taking first a maximum with its lower
endpoint and then a minimum with its upper endpoint. This is continuous
because minimum and maximum are continuous in the order topology. It starts
with the original loop, fixes $x$ and ends at the constant loop.

Composing this contraction in $K$ with the inclusion into $X$ shows
that $\pi_1(X,x)$ is trivial and therefore torsion-free. $\blacksquare$
