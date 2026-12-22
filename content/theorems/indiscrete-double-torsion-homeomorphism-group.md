---
name: Indiscrete double of a $T_0$ space with torsion homeomorphism group has torsion homeomorphism group
kind: transfer
operator: indiscrete-double
clauses:
  - [~arg1.t0, ~arg1.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.IndiscreteDouble.torsionHomeomorphismGroup
lean_proof: "fun h0 ht ↦ let _ := h0; let _ := ht; TopologyByExample.IndiscreteDouble.torsionHomeomorphismGroup"
---
## Statement

If $X$ is [$T_0$](../properties/t0.md) and has a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md), then
its [indiscrete double](../operators/indiscrete-double.md) $X \times I_2$ also has a
torsion homeomorphism group.

## Proof

Let $f$ be an autohomeomorphism of $X \times I_2$. For each $x \in X$, the points $(x, 0)$
and $(x, 1)$ are topologically indistinguishable, so their images under $f$ are
indistinguishable; since $X$ is $T_0$, their first coordinates coincide. Thus $f$ induces
an autohomeomorphism $g$ of $X$ satisfying $\pi_1(f(x, i)) = g(x)$. Because
$\mathrm{Homeo}(X)$ is torsion, $g^n = \mathrm{id}_X$ for some $n \ge 1$. Then $f^n$
maps each two-point fibre $\{x\} \times I_2$ bijectively onto itself, so $f^{2n}$ fixes
every point of $X \times I_2$. $\blacksquare$
