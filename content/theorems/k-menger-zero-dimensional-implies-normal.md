---
name: A space that is k-Menger and zero-dimensional is normal
kind: implication
hypotheses:
- k-menger
- zero-dimensional
conclusion: normal
status: lean
lean: TopologyByExample.ForbiddenTriples.T423
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T423 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is k-Menger](../properties/k-menger.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is normal](../properties/normal.md).

## Proof

$X$ [is completely regular](zero-dimensional-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is k-Lindelöf](k-menger-implies-k-lindelof.md). It follows that $X$ [is Lindelöf](k-lindelof-implies-lindelof.md).

Thus $X$ [is normal](regular-lindelof-implies-normal.md). $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is k-Menger and is not normal.
* [The Cantor set](../spaces/cantor-set/index.md) is k-Menger and is zero-dimensional.
* [Novak's space](../spaces/novak-space/index.md) is not normal and is zero-dimensional.
