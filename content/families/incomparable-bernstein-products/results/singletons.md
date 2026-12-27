---
name: 'No countable intersection isolates a tuple'
order: 10
status: lean
lean: TopologyByExample.BernsteinCross.not_gdelta_at
when: [uncountable]
---
## Statement

If $A$ is uncountable, no point of $X_A$ is a $G_\delta$.

## Proof

Shrink each of countably many open neighbourhoods of $x$ to a basic
one. Together they restrict only countably many coordinates. Changing
one unrestricted coordinate gives a different point in all of them. $\blacksquare$
