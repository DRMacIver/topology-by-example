---
name: Connected Lindelöf Artinian H-spaces are contractible
kind: implication
hypotheses: [artinian, connected, lindelof, h-space]
conclusion: contractible
status: lean
lean: TopologyByExample.ArtinianSpace.contractible_of_unit
---
## Statement

Every [connected](../properties/connected.md)
[Lindelöf](../properties/lindelof.md) [Artinian](../properties/artinian.md)
[H-space](../properties/h-space.md) is [contractible](../properties/contractible.md).

## Proof

Choose a [finite cover by incomparable nonempty ultraconnected open sets](artinian-ultraconnected-cover.md).
As in the [weak contractibility proof](artinian-connected-h-space-implies-weakly-contractible.md),
the identity is homotopic to a map factoring through one member $U$.
Here $U$ is also [Lindelöf](lindelof-ultraconnected-cover.md).
As an ultraconnected Alexandrov space it therefore
[contracts to any chosen point](alexandrov-lindelof-ultraconnected-pointed-contractions.md).
Composing this contraction with the two maps in the factorisation
makes the identity nullhomotopic. $\blacksquare$
