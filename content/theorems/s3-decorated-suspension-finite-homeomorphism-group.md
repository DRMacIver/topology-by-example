---
name: "An $S_3$-decorated suspension has a finite homeomorphism group iff the space does"
kind: transfer
operator: s3-decorated-suspension
rule: iff-all
property: finite-homeomorphism-group
status: lean
lean: TopologyByExample.DecoratedSuspension.finiteHomeomorphismGroup_iff
---
## Statement

The $S_3$-decorated suspension [$S_3$-decorated suspension](../operators/s3-decorated-suspension.md) $S_{S_3}(X)$ has a
[finite homeomorphism group](../properties/finite-homeomorphism-group.md) if and only if
$X$ does.

## Proof

The two closed points $p$ and $q_0$ are preserved as a set by every self-homeomorphism,
and $X$ is intrinsically the set of points specialising to both $p$ and $q_0$. Restriction
gives $\operatorname{Homeo}(S_{S_3}(X)) \cong \operatorname{Homeo}(X) \times S_3$, which is finite if and only if $\operatorname{Homeo}(X)$ is finite.
$\blacksquare$
