---
name: A space that has all countable subsets closed and is sequentially compact is normal
kind: implication
hypotheses:
- countable-sets-closed
- sequentially-compact
conclusion: normal
status: lean
lean: TopologyByExample.ForbiddenTriples.T582
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T582 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is sequentially compact](../properties/sequentially-compact.md), then $X$ [is normal](../properties/normal.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is finite](sequentially-discrete-sequentially-compact-implies-finite.md), and [is compact](finite-implies-compact.md). It follows that $X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is T₁](totally-path-disconnected-implies-t1.md), and [is Alexandrov](finite-implies-alexandrov.md).

It follows that $X$ [is first countable](alexandrov-implies-first-countable.md), [is strongly KC](countable-sets-closed-implies-strongly-kc.md), and [is KC](strongly-kc-implies-kc-space.md). It follows that $X$ [is coherent](kc-implies-coherent.md), [is a Baire space](finite-implies-baire.md), and [is Hausdorff](t1-first-countable-coherent-baire-implies-t2.md).

Thus $X$ [is normal](compact-t2-implies-normal.md). $\blacksquare$

## Examples

* [Misra’s $E_0$](../spaces/misra-e0/index.md) has all countable subsets closed and is not normal.
* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is sequentially compact.
* [The two-limit row fan](../spaces/multi-fan/index.md) is not normal and is sequentially compact.
