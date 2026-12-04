---
name: Non-T₁ biconnected path-connected spaces without a dispersion point are completely normal
kind: implication
hypotheses: [~t1, biconnected, ~has-dispersion-point, path-connected]
conclusion: completely-normal
status: lean
lean: TopologyByExample.completelyNormalSpace_of_not_t1_biconnected_not_dispersion_pathConnected
---
## Statement

Every non-[T₁](../properties/t1.md), [biconnected](../properties/biconnected.md),
[path-connected](../properties/path-connected.md) space that
[has no dispersion point](../properties/has-dispersion-point.md) is
[completely normal](../properties/completely-normal.md).

## Proof

Let $X$ be a non-T₁, biconnected, path-connected space without a dispersion point. As shown in the
proof that such spaces are
[finite](not-t1-biconnected-not-dispersion-path-connected-implies-finite.md), $X$ has at most three
points. As shown in the
[locally connected case](not-t1-biconnected-not-dispersion-locally-connected-implies-completely-normal.md),
any biconnected space with at most three points and no dispersion point has no pair of nonempty
separated sets and is therefore completely normal. $\blacksquare$
