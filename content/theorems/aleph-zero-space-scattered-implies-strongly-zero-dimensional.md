---
name: A space that is an $\aleph_0$-space and scattered is strongly zero-dimensional
kind: implication
hypotheses:
- aleph-zero-space
- scattered
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T505
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T505 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is an $\aleph_0$-space](../properties/aleph-zero-space.md) and [is scattered](../properties/scattered.md), then $X$ [is strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

$X$ [has a countable $k$-network](aleph-zero-space-implies-countable-k-network.md), [has a countable network](countable-k-network-implies-countable-network.md), and [is hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md). It follows that $X$ [is regular Hausdorff](aleph-zero-space-implies-regular-hausdorff.md), [is regular](regular-hausdorff-implies-regular.md), and [is hereditarily paracompact](hereditarily-lindelof-regular-implies-hereditarily-paracompact.md).

It follows that $X$ [is paracompact](hereditarily-paracompact-implies-paracompact.md), [is Hausdorff](regular-hausdorff-implies-t2.md), and [is zero-dimensional](paracompact-t2-scattered-implies-zero-dimensional.md). It follows that $X$ [is Lindelöf](hereditarily-lindelof-implies-lindelof.md), [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md), and [is ultranormal](ultraparacompact-implies-ultranormal.md).

Thus $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is an $\aleph_0$-space and is scattered.
* [The circle](../spaces/circle/index.md) is an $\aleph_0$-space and is not strongly zero-dimensional.
* [The double of Solomon’s scattered space](../spaces/double-solomon/index.md) is scattered and is not strongly zero-dimensional.
