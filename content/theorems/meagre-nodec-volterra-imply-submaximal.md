---
name: 'Volterra implies submaximality in meagre nodec spaces'
kind: implication
hypotheses: [nodec, ~second-category, volterra]
conclusion: submaximal
status: lean
lean: TopologyByExample.NodecSpace.submaximal_of_volterra
lean_proof: TopologyByExample.NodecSpace.submaximal_of_volterra h1 (not_not.mp h2) h3
---
## Statement

Every [Volterra](../properties/volterra.md), [nodec](../properties/nodec.md)
space that is [meagre in itself](../properties/second-category.md)
is [submaximal](../properties/submaximal.md).

## Proof

Let $A$ be dense. The set $B=\operatorname{int} A\cup(X\setminus A)$
is also dense, since any open set missing $X\setminus A$ lies in
$\operatorname{int} A$. Both sets are
[$G_\delta$ sets](meagre-nodec-subsets-gdelta.md). Volterra therefore
makes $A\cap B=\operatorname{int} A$ dense. It follows that $X\setminus A$
is nowhere dense, hence closed by the nodec property. Thus $A$ is open. $\blacksquare$
