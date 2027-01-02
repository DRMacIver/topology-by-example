---
name: 'The Cohen trace hypothesis implies $\operatorname{cov}(\mathcal M)>\aleph_1$'
kind: general
status: lean
lean: TopologyByExample.SetTheory.CohenRowTraces.Hypothesis.cover
axiom_implication:
  hypothesis: cohen-row-traces
  conclusion: ~meagre-covering-aleph-one
---
## Statement

The [Cohen trace hypothesis](../axioms/cohen-row-traces.md) implies
that the [covering number of the meagre ideal](../axioms/meagre-covering-aleph-one.md)
differs from $\aleph_1$.

## Proof

The third clause of the hypothesis gives
$\operatorname{cov}(\mathcal M)>\aleph_1$. $\blacksquare$
