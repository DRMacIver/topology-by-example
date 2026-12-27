---
name: 'Size for discrete targets'
order: 11
status: lean
lean: TopologyByExample.OrdinalFunction.discrete_size
when: [discrete]
---
## Statement

If $G$ is discrete, then $|H_\alpha(G)|=\aleph_\alpha$.

## Proof

The [initial-segment indicators](indicators.md) give the lower
bound. Finite intersections of clopen cuts and their complements
form a base of $K$ of size at most $\aleph_\alpha$. Each clopen
subset of $K$ is compact, so is a finite union of these basic open
sets. Thus there are at most $\aleph_\alpha$ clopen sets.

Since $G$ is separable and discrete, it is countable. The image of
a continuous map $K\to G$ is compact and therefore finite. The map
is determined by the finite list of its values and their clopen
fibres, giving at most $\aleph_\alpha$ possibilities. $\blacksquare$
