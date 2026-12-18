---
name: "An asymmetric suspension is rigid iff the space is"
kind: transfer
operator: asymmetric-suspension
rule: iff-all
property: rigid
status: lean
lean: TopologyByExample.DecoratedSuspension.asymmetricSuspension_rigid_iff
---
## Statement

The asymmetric suspension [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is [rigid](../properties/rigid.md) if and only if $X$ is rigid.

## Proof

The adjoined three-point poset $\{p\} \sqcup \{q_0 < q_1\}$ has trivial order automorphism group, so every self-homeomorphism of
$S_{\mathrm{asym}}(X)$ fixes $p$, $q_0$ and $q_1$ and restricts to a self-homeomorphism of $X$.
Conversely, every self-homeomorphism of $X$ extends uniquely to $S_{\mathrm{asym}}(X)$ by fixing
$p, q_0, q_1$. Thus $\operatorname{Homeo}(S_{\mathrm{asym}}(X)) \cong \operatorname{Homeo}(X)$, which is trivial if and only if $X$ is rigid. $\blacksquare$
