---
value: false
status: lean
lean: TopologyByExample.HalfLineCantorQuotient.not_sequentiallyPseudocompact
---
The copy $e[B]$ is saturated and has
[empty interior](almost-p-space.md), so $q[e[B]]$ is a proper closed
subset of $Q$. By regularity choose a nonempty open set $U$ whose
closure $F$ misses $q[e[B]]$. The map $q:q^{-1}[F]\to F$ is a
continuous bijection from a compact space to a Hausdorff space and
hence a homeomorphism.

Thus $F$ is an F-space, being homeomorphic to a closed subspace of the
[compact Hausdorff F-space](../beta-half-line-remainder/f-space.md) $H^*$.
Indeed, for disjoint cozero sets defined on that closed subspace by
$f$ and $g$, extend $|f|-|g|$ to a continuous real function on $H^*$
by the Tietze extension theorem. Its positive and negative sets are
disjoint cozero sets extending the two given sets, so the latter have
disjoint closures.

If $Q$ were sequentially pseudocompact, so would be its
[regular closed subspace](../../theorems/sequentially-pseudocompact-regular-closed.md) $F$.
As a compact Hausdorff space $F$ is functionally Hausdorff, so it
would be [finite](../../theorems/f-space-functionally-hausdorff-sequentially-pseudocompact-imply-finite.md).
Then $U$ would be a nonempty proper clopen subset of the
[connected](connected.md) space $Q$. $\blacksquare$
