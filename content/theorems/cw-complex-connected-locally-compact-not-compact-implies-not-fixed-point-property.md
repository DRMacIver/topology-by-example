---
name: Non-compact connected locally compact CW-complexes fail the fixed-point property
kind: implication
hypotheses:
- cw-complex
- connected
- locally-compact
- ~compact
conclusion: ~fixed-point-property
status: lean
lean: TopologyByExample.CWComplexes.cw_connected_locallyCompact_noncompact_not_fixedPointProperty
---
## Statement

No non-[compact](../properties/compact.md) [connected](../properties/connected.md) [locally compact](../properties/locally-compact.md) [CW-complex](../properties/cw-complex.md) has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

A connected locally compact CW-complex is $\sigma$-compact with every compact subset second-countable, hence second-countable, locally compact, and Hausdorff, and therefore a locally connected Polish space. Any non-compact locally compact locally connected Polish space admits a fixed-point-free continuous self-map. $\blacksquare$
