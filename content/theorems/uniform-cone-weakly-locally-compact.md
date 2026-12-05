---
name: Uniform-height cones are weakly locally compact if and only if the original space is compact
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.compact, result.weakly-locally-compact]
  - [~result.weakly-locally-compact, arg1.compact]
status: lean
lean: TopologyByExample.UniformCone.weaklyLocallyCompactSpace_iff
lean_proof: "⟨TopologyByExample.UniformCone.weaklyLocallyCompactSpace_iff.mpr, TopologyByExample.UniformCone.weaklyLocallyCompactSpace_iff.mp⟩"
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [weakly locally compact](../properties/weakly-locally-compact.md) if and only if $X$ is compact.

## Proof

*If $X$ is compact.* If $X$ is empty, then $C_u(X) = \{v\}$ is a one-point space and therefore compact; otherwise $C_u(X)$ is [compact](uniform-cone-compact.md). In either case, $C_u(X)$ is weakly locally compact because [compact spaces are weakly locally compact](compact-implies-weakly-locally-compact.md).

*If $C_u(X)$ is weakly locally compact.* Let $K$ be a compact neighbourhood of the apex $v$ in $C_u(X)$. Choose $\varepsilon > 0$ such that $\{z \in C_u(X) : h(z) < \varepsilon\} \subseteq K$, and set $c = \min(\varepsilon / 2, 1)$. Then $0 < c \le 1$ and $c < \varepsilon$. The level set $X \times \{c\} = h^{-1}(\{c\})$ is closed in $C_u(X)$, contained in $K$, and homeomorphic to $X$. As a closed subset of the compact set $K$, the set $X \times \{c\}$ is compact, so $X$ is compact. $\blacksquare$
