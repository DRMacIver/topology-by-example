---
name: A space that is k-Menger and Tychonoff is normal
kind: implication
hypotheses:
- k-menger
- tychonoff-space
conclusion: normal
status: lean
lean: TopologyByExample.ForbiddenTriples.T644
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T644 _ _ h1 hn h2)
---
## Statement

If a space $X$ [is k-Menger](../properties/k-menger.md) and [is Tychonoff](../properties/tychonoff-space.md), then $X$ [is normal](../properties/normal.md).

## Proof

$X$ [is completely regular](tychonoff-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is k-Lindelöf](k-menger-implies-k-lindelof.md). It follows that $X$ [is Lindelöf](k-lindelof-implies-lindelof.md).

Thus $X$ [is normal](regular-lindelof-implies-normal.md). $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is k-Menger and is not normal.
* [The circle](../spaces/circle/index.md) is k-Menger and is Tychonoff.
* [Novak's space](../spaces/novak-space/index.md) is not normal and is Tychonoff.
