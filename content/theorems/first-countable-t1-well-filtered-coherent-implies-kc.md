---
name: Compact sets are closed in first-countable well-filtered coherent T₁ spaces
kind: implication
hypotheses: [t1, well-filtered, coherent, first-countable]
conclusion: kc-space
status: lean
lean: TopologyByExample.OpenProblems.Solutions.TbeOp5145.kcSpace_of_t1_wellFiltered_coherent_firstCountable
---
## Statement

Every [first-countable](../properties/first-countable.md)
[well-filtered](../properties/well-filtered.md)
[coherent](../properties/coherent.md) [$T_1$](../properties/t1.md)
space is [KC](../properties/kc-space.md).

## Proof

Suppose a compact set $K$ omits a point $x$ of its closure. By first
countability there is a sequence in $K$ converging to $x$. Each tail
together with $x$ is compact. Its intersection with $K$ is the range of
the tail, which is compact by coherence since every subset is saturated.

These ranges form a decreasing sequence of nonempty compact saturated
sets. Their intersection is empty, because every point other than $x$
is eventually avoided. Applying well-filteredness with the empty open
set gives a contradiction. $\blacksquare$
