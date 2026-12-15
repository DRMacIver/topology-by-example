---
name: A space that is pseudometrizable and strategically k-Rothberger is σ-relatively compact
kind: implication
hypotheses:
- pseudometrizable
- strategically-k-rothberger
conclusion: sigma-relatively-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T327
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T327 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is pseudometrizable](../properties/pseudometrizable.md) and [is strategically k-Rothberger](../properties/strategically-k-rothberger.md), then $X$ [is σ-relatively compact](../properties/sigma-relatively-compact.md).

## Proof

$X$ [is k-Rothberger](strategically-k-rothberger-implies-k-rothberger.md), [is k-Menger](k-rothberger-implies-k-menger.md), and [is hemicompact](pseudometrizable-k-menger-implies-hemicompact.md). It follows that $X$ [is σ-compact](hemicompact-implies-sigma-compact.md).

Thus $X$ [is σ-relatively compact](sigma-compact-implies-sigma-relatively-compact.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is pseudometrizable and is not σ-relatively compact.
* [The circle](../spaces/circle/index.md) is pseudometrizable and is strategically k-Rothberger.
* [The fortissimo space of cardinality $\aleph_1$](../spaces/fortissimo-aleph-one/index.md) is not σ-relatively compact and is strategically k-Rothberger.
