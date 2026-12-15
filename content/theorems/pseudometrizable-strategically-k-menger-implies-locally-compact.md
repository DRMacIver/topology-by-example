---
name: A space that is pseudometrizable and strategically k-Menger is locally compact
kind: implication
hypotheses:
- pseudometrizable
- strategically-k-menger
conclusion: locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T854
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T854 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is pseudometrizable](../properties/pseudometrizable.md) and [is strategically k-Menger](../properties/strategically-k-menger.md), then $X$ [is locally compact](../properties/locally-compact.md).

## Proof

$X$ [is regular](pseudometrizable-implies-regular.md), [is locally pseudometrizable](pseudometrizable-implies-locally-pseudometrizable.md), and [is first countable](locally-pseudometrizable-implies-first-countable.md). It follows that $X$ [is k-Menger](strategically-k-menger-implies-k-menger.md), [is hemicompact](pseudometrizable-k-menger-implies-hemicompact.md), and [is weakly locally compact](first-countable-hemicompact-implies-weakly-locally-compact.md).

Thus $X$ [is locally compact](regular-weakly-locally-compact-implies-locally-compact.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is not locally compact and is pseudometrizable.
* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is not locally compact and is strategically k-Menger.
* [The circle](../spaces/circle/index.md) is pseudometrizable and is strategically k-Menger.
