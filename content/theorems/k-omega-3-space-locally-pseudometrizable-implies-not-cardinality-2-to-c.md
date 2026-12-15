---
name: A space that is a $k_{\omega,3}$-space and locally pseudometrizable does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- k-omega-3-space
- locally-pseudometrizable
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T871
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T871 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is locally pseudometrizable](../properties/locally-pseudometrizable.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is first countable](locally-pseudometrizable-implies-first-countable.md), [is $k_1$-Hausdorff](k-omega-3-space-implies-k1-hausdorff.md), and [is $k_2$-Hausdorff](k1-hausdorff-implies-k2-hausdorff.md). It follows that $X$ [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md), [is Hausdorff](first-countable-unique-sequential-limits-implies-t2.md), and [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md).

It follows that $X$ [is T₁](unique-sequential-limits-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md). It follows that $X$ [is Lindelöf](sigma-compact-implies-lindelof.md), [has cardinality at most $\mathfrak{c}$](first-countable-lindelof-cardinality.md), and [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md).

Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The continuum cube](../spaces/continuum-cube/index.md) has cardinality equal to $2^{\mathfrak c}$ and is a $k_{\omega,3}$-space.
* [The Erdős star over the discrete power set of the reals](../spaces/power-set-erdos-star/index.md) has cardinality equal to $2^{\mathfrak c}$ and is locally pseudometrizable.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is locally pseudometrizable.
