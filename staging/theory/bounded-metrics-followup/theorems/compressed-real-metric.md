---
name: An incomplete bounded metric with the usual real topology
kind: general
status: lean
lean: TopologyByExample.CompressedRealMetric.metric_spec
references:
  - {source: steen-seebach-2e, locator: 'Example 134, item 8, p. 152'}
---
## Statement

The formula
$$\delta(x,y)=\left|\frac{x}{1+|x|}-\frac{y}{1+|y|}\right|$$
defines an incomplete metric on $\mathbb R$ with its usual topology.
The map $f(x)=x/(1+|x|)$ is an isometry from this metric space onto $(-1,1)$
with its usual distance, and the identity map to the usual real line is a
homeomorphism.

## Proof

The function $f$ is an increasing homeomorphism of $\mathbb R$ onto $(-1,1)$,
with inverse $t\mapsto t/(1-|t|)$. Pulling back the usual distance on this
interval gives exactly $\delta$. Its metric axioms follow from those of the
usual distance and injectivity of $f$. The homeomorphism shows that the
induced topology is the usual real topology. All distances are less than $2$.

If this metric were complete, its isometric image $(-1,1)$ would be a closed
subset of the usual real line. This is false, since $1$ belongs to its closure
but not to the interval. Hence the metric is incomplete.
$\blacksquare$
