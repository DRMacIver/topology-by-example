---
name: When CH fails a space of size $\aleph_1$ is smaller than the continuum
kind: implication
hypotheses: [cardinality-aleph-one]
conclusion: cardinality-less-than-c
axioms: [~ch]
status: lean
lean: TopologyByExample.Cardinals.mk_lt_continuum_of_not_ch
---
## Statement

If the [continuum hypothesis](../axioms/ch.md) fails and $|X|=\aleph_1$, then $|X|<\mathfrak c$.

## Proof

The continuum is uncountable, so $\aleph_1\leq\mathfrak c$. Failure of the continuum hypothesis rules out equality. $\blacksquare$
