---
name: 'Productive Lindelöfness gives Hurewicz finite powers when $\mathfrak d=\aleph_1$'
kind: implication
hypotheses: [productively-lindelof]
conclusion: omega-hurewicz
status: lean
lean: TopologyByExample.MichaelScale.omega_hurewicz
axioms: [dominating-number-aleph-one]
lean_proof: 'TopologyByExample.MichaelScale.omega_hurewicz a1 h1'
references:
  - source: tall-2011-productively
    locator: 'Theorem 10'
    note: 'For the single-space conclusion under the standing $T_3$ assumption.'
---
## Statement

Assume [$\mathfrak d=\aleph_1$](../axioms/dominating-number-aleph-one.md).
Every finite power of a [productively Lindelöf](../properties/productively-lindelof.md)
space is [Hurewicz](../properties/hurewicz.md).

## Proof

A finite power is itself productively Lindelöf. It therefore passes
the [Michael product test for Hurewicz spaces](michael-hurewicz-test.md). $\blacksquare$
