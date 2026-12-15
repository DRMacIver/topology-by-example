---
name: A space that is pseudocompact and a topological manifold is compact
kind: implication
hypotheses:
- pseudocompact
- topological-manifold
conclusion: compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T684
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T684 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is pseudocompact](../properties/pseudocompact.md) and [is a topological manifold](../properties/topological-manifold.md), then $X$ [is compact](../properties/compact.md).

## Proof

$X$ [is Hausdorff](topological-manifold-implies-t2.md), [is locally $n$-Euclidean](topological-manifold-implies-locally-n-euclidean.md), and [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md). It follows that $X$ [is weakly locally compact](locally-euclidean-implies-weakly-locally-compact.md), [is regular](t2-weakly-locally-compact-implies-regular.md), and [is completely regular](regular-weakly-locally-compact-implies-completely-regular.md).

It follows that $X$ [is second countable](topological-manifold-implies-second-countable.md), [has a σ-locally finite base](second-countable-implies-sigma-locally-finite-base.md), and [is countably paracompact](regular-sigma-locally-finite-base-implies-countably-paracompact.md). It follows that $X$ [is countably compact](pseudocompact-countably-paracompact-countably-compact.md), [is Lindelöf](second-countable-implies-lindelof.md), and [is normal](regular-lindelof-implies-normal.md).

It follows that $X$ [is paracompact](regular-lindelof-implies-paracompact.md) and [is fully T₄](normal-paracompact-implies-fully-t4.md). Thus $X$ [is compact](countably-compact-fully-t4-implies-compact.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is not compact and is pseudocompact.
* [The real line](../spaces/real-line/index.md) is not compact and is a topological manifold.
* [The circle](../spaces/circle/index.md) is pseudocompact and is a topological manifold.
