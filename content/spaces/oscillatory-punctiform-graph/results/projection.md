---
name: A continuous bijection onto the real line
status: lean
lean: TopologyByExample.OscillatoryGraph.continuous_bijective_projection
order: 1
---
## Statement

The projection $\pi:G\to\mathbb R$ given by $\pi(x,g(x))=x$ is a continuous bijection.

## Proof

The coordinate projection on the plane is continuous, so its restriction to $G$
is continuous. Each vertical line meets $G$ in exactly one point. Thus the
restriction is bijective. $\blacksquare$
