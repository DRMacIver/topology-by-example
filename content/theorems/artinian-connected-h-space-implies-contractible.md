---
name: Connected Artinian H-spaces are contractible
kind: implication
hypotheses: [artinian, connected, h-space]
conclusion: contractible
status: lean
lean: TopologyByExample.ArtinianSpace.contractible_of_connected_unit
---
## Statement

Every [connected](../properties/connected.md)
[Artinian](../properties/artinian.md) [H-space](../properties/h-space.md)
is [contractible](../properties/contractible.md).

## Proof

Passing to the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
preserves [connectedness](kolmogorov-quotient-connected.md),
[Artinianity](kolmogorov-quotient-artinian.md) and
[the existence of a homotopy unit](kolmogorov-quotient-h-space.md),
and reflects [contractibility](kolmogorov-quotient-contractible.md).
The quotient is [Alexandrov](artinian-implies-alexandrov.md), hence
[locally path connected](alexandrov-implies-locally-path-connected.md)
and therefore [path connected](connected-locally-path-connected-implies-path-connected.md).

Its [finite homotopy model](artinian-t0-finite-homotopy-model.md)
is a compact retract and hence
[contractible](artinian-h-space-compact-retract.md).
The homotopy equivalence gives the result. $\blacksquare$
