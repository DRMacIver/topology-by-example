---
name: A space that is acyclic and has all countable subsets closed is of second category
kind: implication
hypotheses:
- acyclic
- countable-sets-closed
conclusion: second-category
status: lean
lean: TopologyByExample.ForbiddenTriples.T410
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T410 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is acyclic](../properties/acyclic.md) and [has all countable subsets closed](../properties/countable-sets-closed.md), then $X$ [is of second category](../properties/second-category.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [has finitely generated total homology](acyclic-implies-finitely-generated-homology.md). It follows that $X$ [is finite](totally-path-disconnected-finitely-generated-homology-implies-finite.md), [is compact](finite-implies-compact.md), and [is T₁](totally-path-disconnected-implies-t1.md).

It follows that $X$ [is Alexandrov](finite-implies-alexandrov.md), [is first countable](alexandrov-implies-first-countable.md), and [is strongly KC](countable-sets-closed-implies-strongly-kc.md). It follows that $X$ [is KC](strongly-kc-implies-kc-space.md), [is coherent](kc-implies-coherent.md), and [is a Baire space](finite-implies-baire.md).

It follows that $X$ [is Hausdorff](t1-first-countable-coherent-baire-implies-t2.md), [is countable](finite-implies-countable.md), and [is scattered](compact-t2-countable-implies-scattered.md). It follows that $X$ [is discrete](alexandrov-t1-implies-discrete.md), [is connected](acyclic-implies-connected.md), and [has at most one point](discrete-connected-implies-subsingleton.md).

It follows that $X$ [is contractible](subsingleton-acyclic-implies-contractible.md) and [has an isolated point](scattered-no-isolated-implies-not-contractible.md). Thus $X$ [is of second category](isolated-point-implies-second-category.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is acyclic and has all countable subsets closed.
* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is acyclic and is not of second category.
* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is not of second category.
