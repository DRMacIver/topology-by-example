---
name: Infinite cofinite spaces admit H-space structures
kind: implication
hypotheses: [has-cofinite-topology, ~finite]
conclusion: h-space
status: lean
lean: TopologyByExample.HasCofiniteTopology.hSpace
---
## Statement

Every infinite space with the [cofinite topology](../properties/has-cofinite-topology.md)
admits an [H-space structure](../properties/h-space.md).

## Proof

On the underlying set $X$ choose $e\in X$ and a bijection
$f\colon X\times X\to X$. Use the [multiplication with strict unit](../families/cofinite-topology/values/h-space.md)
given by $e\cdot x=x\cdot e=x$ and $x\cdot y=f(x,y)$ if neither
factor is $e$. Every fibre has at most three points, so the preimage of
every proper closed set is finite and hence closed in the T₁ product. $\blacksquare$
