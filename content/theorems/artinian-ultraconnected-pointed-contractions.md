---
name: Pointed contractions of ultraconnected Artinian spaces
kind: implication
hypotheses: [artinian, ultraconnected]
conclusion: pointed-contractions
status: lean
lean: TopologyByExample.ArtinianSpace.pointed_ultraconnected
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md)
[Artinian space](../properties/artinian.md) admits
[pointed contractions at every point](../properties/pointed-contractions.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
preserves [ultraconnectedness](kolmogorov-quotient-ultraconnected.md)
and [Artinianity](kolmogorov-quotient-artinian.md), and reflects
[pointed contractions](kolmogorov-quotient-pointed-contractions.md).
In the quotient choose any point $x$ and a
[finite homotopy model](artinian-t0-finite-homotopy-model.md) relative
to $\{x\}$. The retract is ultraconnected as a continuous image,
since disjoint nonempty closed sets would pull back to such sets.
Being finite, it is Lindelöf and Alexandrov, so it
[contracts fixing $x$](alexandrov-lindelof-ultraconnected-pointed-contractions.md).
Precede this contraction with the deformation to the retraction,
which also fixes $x$. $\blacksquare$
