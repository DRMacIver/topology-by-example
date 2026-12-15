---
name: A space that is acyclic and has all countable subsets closed is not nowhere locally compact
kind: implication
hypotheses:
- acyclic
- countable-sets-closed
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T271
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T271 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is acyclic](../properties/acyclic.md) and [has all countable subsets closed](../properties/countable-sets-closed.md), then $X$ [is not nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is T₁](totally-path-disconnected-implies-t1.md). It follows that $X$ [has finitely generated total homology](acyclic-implies-finitely-generated-homology.md), [is finite](totally-path-disconnected-finitely-generated-homology-implies-finite.md), and [is Alexandrov](finite-implies-alexandrov.md).

It follows that $X$ [is first countable](alexandrov-implies-first-countable.md), [is strongly KC](countable-sets-closed-implies-strongly-kc.md), and [is KC](strongly-kc-implies-kc-space.md). It follows that $X$ [is coherent](kc-implies-coherent.md), [is a Baire space](finite-implies-baire.md), and [is Hausdorff](t1-first-countable-coherent-baire-implies-t2.md).

It follows that $X$ [is compact](finite-implies-compact.md), [is σ-compact](compact-implies-sigma-compact.md), and [is discrete](alexandrov-t1-implies-discrete.md). It follows that $X$ [is connected](acyclic-implies-connected.md), [has at most one point](discrete-connected-implies-subsingleton.md), and [is contractible](subsingleton-acyclic-implies-contractible.md).

Thus $X$ [is not nowhere locally compact](sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is acyclic and has all countable subsets closed.
* [The countable power of the real line](../spaces/real-power/index.md) is acyclic and is nowhere locally compact.
* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is nowhere locally compact.
