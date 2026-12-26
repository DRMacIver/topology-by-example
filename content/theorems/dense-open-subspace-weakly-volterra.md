---
name: 'A dense open subspace detects the weak Volterra property'
kind: general
concerns:
  properties: [weakly-volterra]
status: lean
lean: TopologyByExample.WeaklyVolterraSpace.dense_open_iff
---
## Statement

A space $X$ with dense open subspace $U$ is
[weakly Volterra](../properties/weakly-volterra.md) if and only if $U$
is weakly Volterra.

## Proof

Each dense $G_\delta$ set in $U$ is a $G_\delta$ set in $X$ by
openness and is dense in $X$ by density of $U$. Conversely every dense
$G_\delta$ set in $X$ has dense $G_\delta$ trace in $U$. Thus a disjoint
pair in either space would give one in the other. $\blacksquare$
