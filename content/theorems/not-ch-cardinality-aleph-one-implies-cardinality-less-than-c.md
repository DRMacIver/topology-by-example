---
name: Under failure of CH, a space that has cardinality equal to $\aleph_1$ has cardinality less than $\mathfrak{c}$
kind: implication
hypotheses:
- cardinality-aleph-one
conclusion: cardinality-less-than-c
axioms:
- ~ch
status: lean
lean: TopologyByExample.ForbiddenTriples.m3_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.m3_1 _ a1 h1 hn)
---
## Statement

Assume that the [continuum hypothesis](../axioms/ch.md) fails. If a space $X$ [has cardinality equal to $\aleph_1$](../properties/cardinality-aleph-one.md), then $X$ [has cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md).

## Proof

Cantor's theorem gives $\mathfrak{c}=2^{\aleph_0}>\aleph_0$, so
$\mathfrak{c}$ is at least the first uncountable cardinal $\aleph_1$.
Failure of the continuum hypothesis excludes equality. Thus
$|X|=\aleph_1<\mathfrak{c}$. $\blacksquare$
