---
name: Under CH a space of size continuum has cardinality $\aleph_1$
kind: implication
hypotheses: [cardinality-c]
conclusion: cardinality-aleph-one
axioms: [ch]
status: lean
lean: TopologyByExample.Cardinals.mk_eq_aleph_one_of_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). If $|X|=\mathfrak c$, then $|X|=\aleph_1$.

## Proof

Substitute $\aleph_1$ for $\mathfrak c$ using the continuum hypothesis. $\blacksquare$
