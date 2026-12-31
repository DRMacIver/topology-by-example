---
name: Countable paracompactness for separable collectionwise Hausdorff submetacompact spaces under PFA
kind: implication
hypotheses: [collectionwise-hausdorff, separable, k1-space, t0, submetacompact, k-lindelof, countable-fan-tightness]
conclusion: countably-paracompact
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.countablyParacompact_submeta
lean_proof: "@TopologyByExample.Bisequential.countablyParacompact_submeta X t h1 h2 h3 h4 h5 h6 h7 a1"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [separable](../properties/separable.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[T₀](../properties/t0.md) [$k_1$-space](../properties/k1-space.md)
that is both [submetacompact](../properties/submetacompact.md) and
[$k$-Lindelöf](../properties/k-lindelof.md) and has
[countable fan tightness](../properties/countable-fan-tightness.md)
is [countably paracompact](../properties/countably-paracompact.md).

## Proof

In a T₀ submetacompact space each point has a
[closed specialisation](t0-submetacompact-nonempty-implies-has-closed-point.md).
As the space is Lindelöf, every closed countably compact subset is compact.
The [closed specialisation criterion](pfa-closed-points-countably-paracompact.md)
now applies. $\blacksquare$
