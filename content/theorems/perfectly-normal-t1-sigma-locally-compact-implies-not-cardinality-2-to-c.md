---
name: A space that is perfectly normal T₁ and σ-locally compact does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- perfectly-normal-t1
- sigma-locally-compact
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T639
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T639 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is perfectly normal T₁](../properties/perfectly-normal-t1.md) and [is σ-locally compact](../properties/sigma-locally-compact.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is perfectly normal](perfectly-normal-t1-implies-perfectly-normal.md), [is completely normal](perfectly-normal-implies-completely-normal.md), and [is normal](completely-normal-implies-normal.md). It follows that $X$ [is R₀](perfectly-normal-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is T₁](perfectly-normal-t1-implies-t1.md).

It follows that $X$ [is T₀](t1-implies-t0.md), [is σ-compact](sigma-locally-compact-implies-sigma-compact.md), and [is Lindelöf](sigma-compact-implies-lindelof.md). It follows that $X$ [is realcompact](completely-regular-t0-lindelof-implies-realcompact.md), [is Hausdorff](realcompact-implies-hausdorff.md), and [is a $G_\delta$ space](perfectly-normal-implies-gdelta-space.md).

It follows that $X$ [is hereditarily Lindelöf](gdelta-space-lindelof-implies-hereditarily-lindelof.md), [satisfies the countable chain condition](hereditarily-lindelof-implies-countable-chain-condition.md), and [is weakly locally compact](sigma-locally-compact-implies-weakly-locally-compact.md). It follows that $X$ [is first countable](weakly-locally-compact-perfectly-normal-implies-first-countable.md), [has cardinality at most $\mathfrak{c}$](first-countable-ccc-hausdorff-cardinality.md), and [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md).

Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The Erdős star over the discrete power set of the reals](../spaces/power-set-erdos-star/index.md) has cardinality equal to $2^{\mathfrak c}$ and is perfectly normal T₁.
* [The continuum cube](../spaces/continuum-cube/index.md) has cardinality equal to $2^{\mathfrak c}$ and is σ-locally compact.
* [The circle](../spaces/circle/index.md) is perfectly normal T₁ and is σ-locally compact.
