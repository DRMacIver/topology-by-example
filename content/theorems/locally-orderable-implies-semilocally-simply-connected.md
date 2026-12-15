---
name: Locally orderable spaces are semilocally simply connected
kind: implication
hypotheses: [locally-orderable]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.LocalHomotopy.semiSimple_of_locallyOrderable
---
## Statement

Every [locally orderable](../properties/locally-orderable.md) space is
[semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

For each point choose a [linearly orderable](../properties/linearly-orderable.md)
neighbourhood. It suffices to contract each loop based at that point in
the neighbourhood itself.

A loop in a linearly ordered space contracts fixing its basepoint $x$.
Indeed, its compact image has a least point $a$ and a greatest point $b$.
Choose paths from $a$ and $b$ to $x$ in the image and call their values
at time $t$ respectively $u(t)$ and $v(t)$. At time $t$ clamp each value
of the loop to the interval
$[\min(u(t),x),\max(v(t),x)]$ by taking first a maximum with its lower
endpoint and then a minimum with its upper endpoint. This is continuous
because minimum and maximum are continuous in the order topology. It starts
with the original loop, fixes $x$ and ends at the constant loop. $\blacksquare$
