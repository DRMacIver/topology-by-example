---
name: "An asymmetric suspension has a finite homeomorphism group iff the space does"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: finite-homeomorphism-group
status: lean
lean: TopologyByExample.DecoratedSuspension.finiteHomeomorphismGroup_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ has a
[finite homeomorphism group](../properties/finite-homeomorphism-group.md) if and only if
$X$ does.

## Proof

The two closed points $p$ and $q_0$ are preserved as a set by every self-homeomorphism,
and $X$ is intrinsically the set of points specialising to both $p$ and $q_0$. Restriction
gives $\operatorname{Homeo}(S_{\mathrm{asym}}(X)) \cong \operatorname{Homeo}(X)$, which is finite if and only if $\operatorname{Homeo}(X)$ is finite.
$\blacksquare$
