---
name: 'Contractible $\omega$-bounded completely normal Hausdorff spaces are compact'
kind: implication
hypotheses: [t2, completely-normal, contractible, omega-bounded]
conclusion: compact
status: lean
lean: TopologyByExample.OrdinalContraction.compact_of_contractible
---
## Statement

Every [contractible](../properties/contractible.md)
[$\omega$-bounded](../properties/omega-bounded.md)
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space is [compact](../properties/compact.md).

## Proof

Apply the [compactness criterion for an embedding](nullhomotopic-omega-bounded-subspaces.md)
to the identity. Contractibility supplies its homotopy to a constant map.
$\blacksquare$

The [long ray](../spaces/long-ray/index.md) shows why
[weak contractibility](../spaces/long-ray/weakly-contractible.md) alone
does not suffice. It is
[$\omega$-bounded](../spaces/long-ray/omega-bounded.md) and
[noncompact](../spaces/long-ray/compact.md).
