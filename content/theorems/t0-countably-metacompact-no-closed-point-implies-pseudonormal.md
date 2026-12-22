---
name: Countably metacompact T₀ spaces without closed points are pseudonormal
kind: implication
hypotheses: [t0, countably-metacompact, ~has-closed-point]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.pseudonormal_of_t0_countablyMetacompact_noClosedPoint
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[T₀](../properties/t0.md) space with [no closed point](../properties/has-closed-point.md)
is [pseudonormal](../properties/pseudonormal.md).

## Proof

Suppose $F$ is a nonempty countable closed subset. The subspace $F$
is [countably metacompact](closed-subspace-countably-metacompact.md).
It is [meta-Lindelöf](../properties/meta-lindelof.md) since any open
cover has a countable subcover obtained by choosing one member per
point. As $F$ is also T₀, it
[has a closed point](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
That point is closed in the whole space, a contradiction.

Thus every countable closed subset is empty and can be separated from
any closed set by the empty set and the whole space. $\blacksquare$
