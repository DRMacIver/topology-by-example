---
name: Countable paracompactness for separable collectionwise Hausdorff D-spaces under PFA
kind: implication
hypotheses: [collectionwise-hausdorff, separable, k1-space, van-douwen-d-space, k-lindelof, countable-fan-tightness]
conclusion: countably-paracompact
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.countablyParacompact_dSpace
lean_proof: "@TopologyByExample.Bisequential.countablyParacompact_dSpace X t h1 h2 h3 h4 h5 h6 a1"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [separable](../properties/separable.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$k_1$-space](../properties/k1-space.md) that is both
[a D-space](../properties/van-douwen-d-space.md) and
[$k$-Lindelöf](../properties/k-lindelof.md) and has
[countable fan tightness](../properties/countable-fan-tightness.md)
is [countably paracompact](../properties/countably-paracompact.md).

## Proof

Each point has a [closed specialisation](collectionwise-d-compact-finite-closures.md)
by applying the D-space property to its closure. As the space is Lindelöf,
every closed countably compact subset is compact.
The [closed specialisation criterion](pfa-closed-points-countably-paracompact.md)
now applies. $\blacksquare$
