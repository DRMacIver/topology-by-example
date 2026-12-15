---
name: A space that is semilocally contractible and a Stone space is hereditarily realcompact
kind: implication
hypotheses:
- semilocally-contractible
- stone-space
conclusion: hereditarily-realcompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T433
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T433 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is a Stone space](../properties/stone-space.md), then $X$ [is hereditarily realcompact](../properties/hereditarily-realcompact.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [has open components](open-path-components-implies-open-components.md), and [is totally disconnected](stone-space-implies-totally-disconnected.md). It follows that $X$ [is discrete](open-components-totally-disconnected-implies-discrete.md), [is locally connected](discrete-implies-locally-connected.md), and [is compact](stone-space-implies-compact.md).

It follows that $X$ [is Hausdorff](stone-space-implies-t2.md), [is normal](compact-t2-implies-normal.md), and [is σ-compact](compact-implies-sigma-compact.md). It follows that $X$ [is zero-dimensional](normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional.md), [is Lindelöf](sigma-compact-implies-lindelof.md), and [is second countable](locally-connected-zero-dimensional-lindelof-implies-second-countable.md).

It follows that $X$ [is hereditarily Lindelöf](second-countable-implies-hereditarily-lindelof.md), [is weakly locally compact](compact-implies-weakly-locally-compact.md), and [is Čech complete](weakly-locally-compact-t2-implies-cech-complete.md). It follows that $X$ [is Tychonoff](cech-complete-implies-tychonoff-space.md).

Thus $X$ [is hereditarily realcompact](hereditarily-lindelof-tychonoff-space-implies-hereditarily-realcompact.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not hereditarily realcompact and is semilocally contractible.
* [The Tychonoff plank](../spaces/tychonoff-plank/index.md) is not hereditarily realcompact and is a Stone space.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is a Stone space.
