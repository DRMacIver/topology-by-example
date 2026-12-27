---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.FiniteLevels.Point.discrete_triples
    lean_proof: 'TopologyByExample.FiniteLevels.Point.discrete_triples.mpr'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.FiniteLevels.Point.discrete_triples
    lean_proof: 'fun h ↦ mt TopologyByExample.FiniteLevels.Point.discrete_triples.mp h'
---
The singletons form a closed discrete set of size $\aleph_1$.
Every triple or pair has a neighbourhood excluding all singletons,
and requiring one ordinal isolates its singleton within the set.
Under the [continuum hypothesis](../../axioms/ch.md) this suffices.
Otherwise [the entire space is smaller](cardinality-less-than-c.md)
than $\mathfrak c$. $\blacksquare$
