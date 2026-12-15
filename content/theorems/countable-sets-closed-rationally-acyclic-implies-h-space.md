---
name: A space that has all countable subsets closed and is rationally acyclic admits an H-space structure
kind: implication
hypotheses:
- countable-sets-closed
- rationally-acyclic
conclusion: h-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T389
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T389 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is rationally acyclic](../properties/rationally-acyclic.md), then $X$ [admits an H-space structure](../properties/h-space.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [has torsion-free homology](totally-path-disconnected-implies-torsion-free-homology.md). It follows that $X$ [is acyclic](rationally-acyclic-torsion-free-homology-implies-acyclic.md), [has finitely generated total homology](acyclic-implies-finitely-generated-homology.md), and [is finite](totally-path-disconnected-finitely-generated-homology-implies-finite.md).

It follows that $X$ [is Alexandrov](finite-implies-alexandrov.md), [is T₁](totally-path-disconnected-implies-t1.md), and [is discrete](alexandrov-t1-implies-discrete.md). It follows that $X$ [is a CW-complex](discrete-implies-cw-complex.md), [is compact](finite-implies-compact.md), and [is connected](rationally-acyclic-implies-connected.md).

It follows that $X$ [is first countable](alexandrov-implies-first-countable.md), [is strongly KC](countable-sets-closed-implies-strongly-kc.md), and [is KC](strongly-kc-implies-kc-space.md). It follows that $X$ [is coherent](kc-implies-coherent.md), [is a Baire space](finite-implies-baire.md), and [is Hausdorff](t1-first-countable-coherent-baire-implies-t2.md).

It follows that $X$ [is normal](compact-t2-implies-normal.md), [is a P-space](alexandrov-implies-p-space.md), and [has dimension at most one](normal-p-space-implies-dim-at-most-one.md). It follows that $X$ [has an abelian fundamental group](totally-path-disconnected-implies-abelian-fundamental-group.md), [does not have vanishing Euler characteristic](rationally-acyclic-implies-not-euler-characteristic-zero.md), and [is contractible](cw-compact-connected-dim1-abelian-not-contractible-implies-euler-zero.md).

Thus $X$ [admits an H-space structure](cw-compact-contractible-implies-h-space.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and does not admit an H-space structure.
* [The one-point space](../spaces/one-point-space/index.md) has all countable subsets closed and is rationally acyclic.
* [The cylinder on the real projective plane](../spaces/rp2-cylinder/index.md) does not admit an H-space structure and is rationally acyclic.
