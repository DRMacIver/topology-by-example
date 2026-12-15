---
name: A space that is pseudometrizable and strategically k-Menger is a Baire space
kind: implication
hypotheses:
- pseudometrizable
- strategically-k-menger
conclusion: baire
status: lean
lean: TopologyByExample.ForbiddenTriples.T512
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T512 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is pseudometrizable](../properties/pseudometrizable.md) and [is strategically k-Menger](../properties/strategically-k-menger.md), then $X$ [is a Baire space](../properties/baire.md).

## Proof

$X$ [is regular](pseudometrizable-implies-regular.md), [is locally pseudometrizable](pseudometrizable-implies-locally-pseudometrizable.md), and [is first countable](locally-pseudometrizable-implies-first-countable.md). It follows that $X$ [is k-Menger](strategically-k-menger-implies-k-menger.md), [is hemicompact](pseudometrizable-k-menger-implies-hemicompact.md), and [is weakly locally compact](first-countable-hemicompact-implies-weakly-locally-compact.md).

Thus $X$ [is a Baire space](regular-weakly-locally-compact-implies-baire.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is not a Baire space and is pseudometrizable.
* [He's locally compact dcpo](../spaces/he-dcpo/index.md) is not a Baire space and is strategically k-Menger.
* [The circle](../spaces/circle/index.md) is pseudometrizable and is strategically k-Menger.
