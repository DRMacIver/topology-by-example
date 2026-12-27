---
name: 'Productive Lindelöfness gives ω-Menger when $\mathfrak b=\aleph_1$'
kind: implication
hypotheses: [productively-lindelof]
conclusion: omega-menger
status: lean
lean: TopologyByExample.MichaelScale.omega_menger
axioms: [bounding-number-aleph-one]
lean_proof: 'TopologyByExample.MichaelScale.omega_menger a1 h1'
references:
  - source: tall-2011-productively
    locator: 'Theorem 7'
    note: 'The Menger conclusion for a single $T_3$ space.'
  - source: tall-tsaban-2011-productively
    locator: 'Theorem 2.8'
    note: 'Hurewicz finite powers under CH for sequential $T_3$ spaces.'
---
## Statement

Assume [$\mathfrak b=\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [productively Lindelöf](../properties/productively-lindelof.md)
space is [ω-Menger](../properties/omega-menger.md).

## Proof

The [scale modification](../families/michael-scale-powers/results/scale.md)
is Lindelöf and contains uncountably many isolated ranges. Apply the
[single-product test](michael-menger-test.md) to each finite power of
the given space, since productive Lindelöfness is preserved by finite
products. The resulting Menger property of every finite power is
equivalent to the ω-Menger property. $\blacksquare$
