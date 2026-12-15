---
name: A space that is limit point compact and perfectly normal T₁ does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- limit-point-compact
- perfectly-normal-t1
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T416
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T416 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is limit point compact](../properties/limit-point-compact.md) and [is perfectly normal T₁](../properties/perfectly-normal-t1.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is perfectly normal](perfectly-normal-t1-implies-perfectly-normal.md), [is completely normal](perfectly-normal-implies-completely-normal.md), and [is normal](completely-normal-implies-normal.md). It follows that $X$ [is R₀](perfectly-normal-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is T₁](perfectly-normal-t1-implies-t1.md).

It follows that $X$ [is T₀](t1-implies-t0.md), [is functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md), and [is Urysohn](functionally-hausdorff-implies-urysohn.md). It follows that $X$ [is Hausdorff](urysohn-implies-t2.md), [has countable extent](limit-point-compact-implies-countable-extent.md), and [is a $G_\delta$ space](perfectly-normal-implies-gdelta-space.md).

It follows that $X$ [has countable spread](countable-extent-t1-gdelta-space-implies-countable-spread.md), [satisfies the countable chain condition](countable-spread-implies-countable-chain-condition.md), and [is countably compact](t1-limit-point-compact-implies-countably-compact.md). It follows that $X$ [is first countable](countably-compact-perfectly-normal-implies-first-countable.md), [has cardinality at most $\mathfrak{c}$](first-countable-ccc-hausdorff-cardinality.md), and [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md).

Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [Novak's space](../spaces/novak-space/index.md) has cardinality equal to $2^{\mathfrak c}$ and is limit point compact.
* [The Erdős star over the discrete power set of the reals](../spaces/power-set-erdos-star/index.md) has cardinality equal to $2^{\mathfrak c}$ and is perfectly normal T₁.
* [The circle](../spaces/circle/index.md) is limit point compact and is perfectly normal T₁.
