---
name: Locally compact CW-complexes are semimetrizable
kind: implication
hypotheses: [cw-complex, locally-compact]
conclusion: semimetrizable
status: lean
lean: TopologyByExample.CWComplexes.cw_semimetrizable_iff_locallyCompact
lean_proof: "TopologyByExample.CWComplexes.cw_semimetrizable_iff_locallyCompact.mpr inferInstance"
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[CW-complex](../properties/cw-complex.md) is
[semimetrizable](../properties/semimetrizable.md).

## Proof

Perfect normality and local compactness give
[first countability](weakly-locally-compact-perfectly-normal-implies-first-countable.md).
The complex is therefore weakly first countable, hence
[symmetrizable](cw-weakly-first-countable-symmetrizable.md).
A [Hausdorff Fréchet–Urysohn symmetrizable space is semimetrizable](frechet-urysohn-symmetrizable-t2-implies-semimetrizable.md).
$\blacksquare$
