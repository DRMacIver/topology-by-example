---
name: Finite T₀ spaces are sober
kind: implication
hypotheses: [finite, t0]
conclusion: sober
status: lean
lean: TopologyByExample.soberSpace_of_finite_of_t0Space
---
## Statement

Every [finite](../properties/finite.md) [T₀](../properties/t0.md) space is [sober](../properties/sober.md).

## Proof

Let $X$ be finite and T₀, and let $F \subseteq X$ be a nonempty irreducible closed subset. Then $F = \bigcup_{x \in F} \overline{\{x\}}$ is a finite union of closed subsets, so by irreducibility $F = \overline{\{x\}}$ for some $x \in F$, which is unique because $X$ is T₀. $\blacksquare$
