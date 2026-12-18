---
name: "No $S_3$-decorated suspension has an abelian homeomorphism group"
kind: transfer
operator: s3-decorated-suspension
clauses:
  - [~result.abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.DecoratedSuspension.s3DecoratedSuspension_not_abelian
---
## Statement

No $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

Every permutation of the three incomparable leaves $q_1, q_2, q_3$ extends to a
self-homeomorphism of $S_{S_3}(X)$ fixing $X$, $p$ and $q_0$ pointwise. Because $S_3$ is
non-abelian (the transpositions swapping $q_1, q_2$ and $q_2, q_3$ do not commute),
$\operatorname{Homeo}(S_{S_3}(X))$ is not abelian. $\blacksquare$
