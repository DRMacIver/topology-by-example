---
name: Weakly first countable CW-complexes are symmetrizable
kind: implication
hypotheses: [cw-complex, weakly-first-countable]
conclusion: symmetrizable
status: lean
lean: TopologyByExample.CWComplexes.cw_symmetrizable_iff_weak
lean_proof: "TopologyByExample.CWComplexes.cw_symmetrizable_iff_weak.mpr inferInstance"
---
## Statement

A [weakly first countable](../properties/weakly-first-countable.md)
[CW-complex](../properties/cw-complex.md) is
[symmetrizable](../properties/symmetrizable.md).

## Proof

By the [closed cell criterion](cw-symmetrizable-closed-cells.md),
weak first countability forces the closed cells to form a
point-finite family, and this suffices for symmetrizability.
$\blacksquare$
