---
name: Closed extensions preserve and reflect quasi-sobriety
kind: transfer
operator: closed-extension
rule: iff-all
property: quasi-sober
status: lean
lean: TopologyByExample.ClosedExtension.quasiSober_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ is
[quasi-sober](../properties/quasi-sober.md) if and only if $X$ is.

## Proof

*If $X$ is quasi-sober.* A nonempty irreducible closed set in $X^+$
containing the new point $p$ is the whole space, with
[generic point $p$](closed-extension-has-generic-point.md).
One avoiding $p$ is an irreducible closed subset of $X$. Its generic
point in $X$ has the same closure in $X^+$, since $X$ is closed there.

*If $X^+$ is quasi-sober.* Every nonempty irreducible closed subset
of $X$ is closed in $X^+$ and remains irreducible, since its subspace
topology is unchanged. Its generic point in $X^+$ lies in the subset
itself, so it is also generic there in $X$. $\blacksquare$
