---
name: A space that has cardinality equal to $2^{\mathfrak c}$ does not have cardinality less than $2^{\mathfrak c}$
kind: implication
hypotheses:
- cardinality-2-to-c
conclusion: ~cardinality-less-than-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.c1_3
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_3 _ h1 hn)
---
## Statement

If a space $X$ [has cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md), then $X$ [does not have cardinality less than $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md).

## Proof

If $|X|=2^{\mathfrak{c}}$, then $|X|<2^{\mathfrak{c}}$ would make
a cardinal strictly smaller than itself. $\blacksquare$
