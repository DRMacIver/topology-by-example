---
name: A space that is acyclic and has all countable subsets closed has the homeomorphism fixed-point property
kind: implication
hypotheses:
- acyclic
- countable-sets-closed
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.ForbiddenTriples.T242
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T242 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is acyclic](../properties/acyclic.md) and [has all countable subsets closed](../properties/countable-sets-closed.md), then $X$ [has the homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [has finitely generated total homology](acyclic-implies-finitely-generated-homology.md). It follows that $X$ [is finite](totally-path-disconnected-finitely-generated-homology-implies-finite.md), [is Alexandrov](finite-implies-alexandrov.md), and [is T₁](totally-path-disconnected-implies-t1.md).

It follows that $X$ [is discrete](alexandrov-t1-implies-discrete.md), [is a CW-complex](discrete-implies-cw-complex.md), and [is connected](acyclic-implies-connected.md). It follows that $X$ [is compact](finite-implies-compact.md), [is first countable](alexandrov-implies-first-countable.md), and [is strongly KC](countable-sets-closed-implies-strongly-kc.md).

It follows that $X$ [is KC](strongly-kc-implies-kc-space.md), [is coherent](kc-implies-coherent.md), and [is a Baire space](finite-implies-baire.md). It follows that $X$ [is Hausdorff](t1-first-countable-coherent-baire-implies-t2.md), [is normal](compact-t2-implies-normal.md), and [is a P-space](alexandrov-implies-p-space.md).

It follows that $X$ [has dimension at most one](normal-p-space-implies-dim-at-most-one.md), [has at most one point](discrete-connected-implies-subsingleton.md), and [is contractible](subsingleton-acyclic-implies-contractible.md). It follows that $X$ [has the fixed-point property](cw-compact-connected-dim1-contractible-implies-fpp.md).

Thus $X$ [has the homeomorphism fixed-point property](fixed-point-property-implies-hfpp.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is acyclic and has all countable subsets closed.
* [The real line](../spaces/real-line/index.md) is acyclic and does not have the homeomorphism fixed-point property.
* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and does not have the homeomorphism fixed-point property.
