---
name: 'Almost discrete Alexandrov spaces'
kind: general
concerns: {properties: [almost-discrete, alexandrov]}
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.alexandrovDiscrete_iff
---
## Statement

Let $X$ be an [almost discrete](../properties/almost-discrete.md) space, let $p$ be the only point of $X$ that is not isolated, and let $M$ be the intersection of all neighbourhoods of $p$. Then $X$ is [Alexandrov](../properties/alexandrov.md) if and only if $M$ is a neighbourhood of $p$.

## Proof

The set $M$ is the intersection of all open neighbourhoods of $p$. So if $X$ is Alexandrov, then $M$ is an open neighbourhood of $p$.

Conversely, let $M$ be a neighbourhood of $p$, and let $W$ be an intersection of open sets. If $p \notin W$, then $W$ is open, because all its points are isolated. If $p \in W$, then $M \subseteq W$. So $W$ is a neighbourhood
of $p$ and of all its other points, and hence open. $\blacksquare$
