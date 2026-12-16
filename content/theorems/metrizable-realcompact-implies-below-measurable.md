---
name: 'Realcompact metrizable spaces have nonmeasurable cardinality'
kind: implication
hypotheses: [metrizable, realcompact]
conclusion: below-measurable
status: lean
lean: TopologyByExample.PiReal4.metric_small
cross_ids:
  pi-base: [T000394]
---
## Statement

Every realcompact metrizable space has cardinality below every measurable cardinal.

## Proof

Let $F$ be a countably complete ultrafilter. Every real-valued
function is constant on a member of $F$, since there are fewer real
numbers than any measurable cardinal. Thus the continuous real
functions have limits along $F$. Under the evaluation embedding
these limits give a point of the closure of the image and hence, by
realcompactness, a point of the image. Consequently $F$ converges
to a point $x$. The distance to $x$ is constant on a member of $F$,
and its constant value must be zero. Hence $\{x\}\in F$.
$\blacksquare$
