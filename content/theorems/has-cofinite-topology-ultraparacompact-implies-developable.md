---
name: A space that has the cofinite topology and is ultraparacompact is developable
kind: implication
hypotheses:
- has-cofinite-topology
- ultraparacompact
conclusion: developable
status: lean
lean: TopologyByExample.ForbiddenTriples.T818
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T818 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [has the cofinite topology](../properties/has-cofinite-topology.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is developable](../properties/developable.md).

## Proof

$X$ [is Noetherian](has-cofinite-topology-implies-noetherian.md), [is locally connected](noetherian-implies-locally-connected.md), and [is ultranormal](ultraparacompact-implies-ultranormal.md). It follows that $X$ [is normal](ultranormal-implies-normal.md), [is T₁](has-cofinite-topology-implies-t1.md), and [is R₀](t1-implies-r0.md).

It follows that $X$ [is completely regular](normal-r0-implies-completely-regular.md), [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), and [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). It follows that $X$ [is strongly paracompact](ultraparacompact-implies-strongly-paracompact.md), [is paracompact](strongly-paracompact-implies-paracompact.md), and [satisfies the countable chain condition](noetherian-implies-ccc.md).

It follows that $X$ [is Lindelöf](paracompact-countable-chain-condition-implies-lindelof.md), [is second countable](locally-connected-zero-dimensional-lindelof-implies-second-countable.md), and [is T₀](t1-implies-t0.md). It follows that $X$ [is realcompact](completely-regular-t0-lindelof-implies-realcompact.md), [is Hausdorff](realcompact-implies-hausdorff.md), and [is compact](noetherian-implies-compact.md).

It follows that $X$ [is σ-compact](compact-implies-sigma-compact.md). Thus $X$ [is developable](second-countable-t2-sigma-compact-implies-developable.md). $\blacksquare$

## Examples

* [The cofinite topology on $\mathbb{R}$](../spaces/cofinite-reals/index.md) is not developable and has the cofinite topology.
* [Arens space](../spaces/arens-space/index.md) is not developable and is ultraparacompact.
* [The empty space](../spaces/empty-space/index.md) has the cofinite topology and is ultraparacompact.
