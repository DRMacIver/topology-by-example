---
name: 'A dense open subspace detects the Volterra property'
kind: general
concerns:
  properties: [volterra]
status: lean
lean: TopologyByExample.VolterraSpace.dense_open_iff
---
## Statement

A space $X$ with dense open subspace $U$ is
[Volterra](../properties/volterra.md) if and only if $U$ is Volterra.

## Proof

Use [open heredity](open-subspace-volterra.md) for the forward implication.
Conversely dense $G_\delta$ sets of $X$ induce dense $G_\delta$ sets
in $U$. If the latter have dense intersection in $U$, this intersection
is dense in $X$ as $U$ is dense there. $\blacksquare$
