---
name: A space that has countably many continuous self-maps and is a $k_{\omega,3}$-space is hereditarily collectionwise normal
kind: implication
hypotheses:
- countable-endomorphisms
- k-omega-3-space
conclusion: hereditarily-collectionwise-normal
status: lean
lean: TopologyByExample.ForbiddenTriples.T251
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T251 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has countably many continuous self-maps](../properties/countable-endomorphisms.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md).

## Proof

$X$ [is countable](countable-endomorphisms-implies-countable.md), [is hereditarily Lindelöf](countable-implies-hereditarily-lindelof.md), and [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md). It follows that $X$ [is Hausdorff](normal-hausdorff-implies-t2.md), [is T₁](t2-implies-t1.md), and [is normal](normal-hausdorff-implies-normal.md).

It follows that $X$ [is pseudonormal](normal-implies-pseudonormal.md), [is regular](t1-pseudonormal-implies-regular.md), and [is hereditarily paracompact](hereditarily-lindelof-regular-implies-hereditarily-paracompact.md). Thus $X$ [is hereditarily collectionwise normal](hereditarily-paracompact-t2-implies-hereditarily-collectionwise-normal.md). $\blacksquare$

## Examples

* [The pseudocircle](../spaces/pseudocircle/index.md) has countably many continuous self-maps and is not hereditarily collectionwise normal.
* [The empty space](../spaces/empty-space/index.md) has countably many continuous self-maps and is a $k_{\omega,3}$-space.
* [Helly space](../spaces/helly-space/index.md) is not hereditarily collectionwise normal and is a $k_{\omega,3}$-space.
