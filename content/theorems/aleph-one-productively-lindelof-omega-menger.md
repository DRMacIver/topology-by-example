---
name: 'Productively Lindelöf spaces of size $\aleph_1$ are ω-Menger'
kind: implication
hypotheses: [productively-lindelof, cardinality-aleph-one]
conclusion: omega-menger
status: lean
lean: TopologyByExample.MichaelScale.omega_menger_aleph_one
lean_proof: 'TopologyByExample.MichaelScale.omega_menger_aleph_one h1 h2'
references:
  - source: tall-2011-productively
    locator: 'Corollary 8'
    note: 'The Menger property for productively Lindelöf $T_3$ spaces covered by at most $\aleph_1$ compact sets.'
---
## Statement

Every [productively Lindelöf](../properties/productively-lindelof.md)
space of size $\aleph_1$ is [ω-Menger](../properties/omega-menger.md).

## Proof

If $\mathfrak b=\aleph_1$, apply the [bounding number theorem](small-b-productively-lindelof-omega-menger.md).
Otherwise each finite power is Lindelöf of size below $\mathfrak b$.
Reduce each of a sequence of open covers to a countable subcover
and record the first index covering each point. One function eventually
bounds the sequences of indices of all the points. Taking the initial
segments up to this bound gives the Menger property in each finite power. $\blacksquare$
