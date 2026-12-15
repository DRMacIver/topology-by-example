---
name: A space that has open components and is a Stone space is hereditarily realcompact
kind: implication
hypotheses:
- open-components
- stone-space
conclusion: hereditarily-realcompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T268
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T268 _ _ hn h1 h2)
---
## Statement

If a space $X$ [has open components](../properties/open-components.md) and [is a Stone space](../properties/stone-space.md), then $X$ [is hereditarily realcompact](../properties/hereditarily-realcompact.md).

## Proof

$X$ [is totally disconnected](stone-space-implies-totally-disconnected.md), [is discrete](open-components-totally-disconnected-implies-discrete.md), and [is locally connected](discrete-implies-locally-connected.md). It follows that $X$ [is compact](stone-space-implies-compact.md), [is Hausdorff](stone-space-implies-t2.md), and [is normal](compact-t2-implies-normal.md).

It follows that $X$ [is σ-compact](compact-implies-sigma-compact.md), [is zero-dimensional](normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional.md), and [is Lindelöf](sigma-compact-implies-lindelof.md). It follows that $X$ [is second countable](locally-connected-zero-dimensional-lindelof-implies-second-countable.md), [is hereditarily Lindelöf](second-countable-implies-hereditarily-lindelof.md), and [is weakly locally compact](compact-implies-weakly-locally-compact.md).

It follows that $X$ [is Čech complete](weakly-locally-compact-t2-implies-cech-complete.md) and [is Tychonoff](cech-complete-implies-tychonoff-space.md). Thus $X$ [is hereditarily realcompact](hereditarily-lindelof-tychonoff-space-implies-hereditarily-realcompact.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not hereditarily realcompact and has open components.
* [The Tychonoff plank](../spaces/tychonoff-plank/index.md) is not hereditarily realcompact and is a Stone space.
* [The empty space](../spaces/empty-space/index.md) has open components and is a Stone space.
