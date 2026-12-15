---
name: A space that is pseudometrizable and strategically k-Rothberger is locally relatively compact
kind: implication
hypotheses:
- pseudometrizable
- strategically-k-rothberger
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T172
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T172 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is pseudometrizable](../properties/pseudometrizable.md) and [is strategically k-Rothberger](../properties/strategically-k-rothberger.md), then $X$ [is locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

$X$ [is regular](pseudometrizable-implies-regular.md), [is locally pseudometrizable](pseudometrizable-implies-locally-pseudometrizable.md), and [is first countable](locally-pseudometrizable-implies-first-countable.md). It follows that $X$ [is k-Rothberger](strategically-k-rothberger-implies-k-rothberger.md), [is k-Menger](k-rothberger-implies-k-menger.md), and [is hemicompact](pseudometrizable-k-menger-implies-hemicompact.md).

It follows that $X$ [is weakly locally compact](first-countable-hemicompact-implies-weakly-locally-compact.md). Thus $X$ [is locally relatively compact](regular-weakly-locally-compact-implies-locally-relatively-compact.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is not locally relatively compact and is pseudometrizable.
* [He's locally compact dcpo](../spaces/he-dcpo/index.md) is not locally relatively compact and is strategically k-Rothberger.
* [The circle](../spaces/circle/index.md) is pseudometrizable and is strategically k-Rothberger.
