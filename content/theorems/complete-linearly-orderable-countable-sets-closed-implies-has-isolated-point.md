---
name: A space that is completely linearly orderable and has all countable subsets closed has an isolated point
kind: implication
hypotheses:
- complete-linearly-orderable
- countable-sets-closed
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.ForbiddenTriples.T224
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T224 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is completely linearly orderable](../properties/complete-linearly-orderable.md) and [has all countable subsets closed](../properties/countable-sets-closed.md), then $X$ [has an isolated point](../properties/has-isolated-point.md).

## Proof

Suppose instead that $X$ has no isolated point. It follows that $X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is linearly orderable](complete-linearly-orderable-implies-linearly-orderable.md), and [is compact](complete-linearly-orderable-implies-compact.md).

It follows that $X$ [is countably compact](compact-implies-countably-compact.md), [is sequentially compact](linearly-orderable-countably-compact-implies-sequentially-compact.md), and [is finite](sequentially-discrete-sequentially-compact-implies-finite.md). It follows that $X$ [is a Baire space](finite-implies-baire.md), [is countable](finite-implies-countable.md), and [is Hausdorff](linearly-orderable-implies-t2.md).

It follows that $X$ [is T₁](t2-implies-t1.md), [is not of second category](countable-t1-second-category-implies-isolated-point.md), and [has at most one point](baire-not-second-category-implies-subsingleton.md). It follows that $X$ [admits an H-space structure](complete-linearly-orderable-implies-h-space.md), [is a P-space](sequentially-discrete-linearly-orderable-implies-p-space.md), and [is weakly locally compact](compact-implies-weakly-locally-compact.md).

It follows that $X$ [is discrete](p-space-weakly-locally-compact-discrete.md), [is scattered](discrete-implies-scattered.md), and [is not contractible](scattered-no-isolated-implies-not-contractible.md). But $X$ [is contractible](subsingleton-h-space-implies-contractible.md), a contradiction. $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is completely linearly orderable and has all countable subsets closed.
* [The Cantor set](../spaces/cantor-set/index.md) is completely linearly orderable and has no isolated point.
* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and has no isolated point.
