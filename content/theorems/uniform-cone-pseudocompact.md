---
name: Uniform-height cones and pseudocompactness
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.pseudocompact, result.pseudocompact]
  - [~result.pseudocompact, arg1.pseudocompact]
status: lean
lean: TopologyByExample.uniformCone_pseudocompactSpace
lean_proof: "⟨fun h ↦ TopologyByExample.uniformCone_pseudocompactSpace h, fun h ↦ by let := h; exact TopologyByExample.UniformCone.pseudocompactSpace_of (X := X)⟩"
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over $X$ is [pseudocompact](../properties/pseudocompact.md) if and only if $X$ is.

## Proof

*The cone over a pseudocompact space is pseudocompact.* Suppose that $X$ is pseudocompact, and let $f$ be a continuous real-valued function on the uniform-height cone over $X$. By continuity at the apex, there exists $\varepsilon > 0$ such that $|f(z) - f(\text{apex})| < 1$ whenever the height of $z$ is less than $\varepsilon$. On the complementary closed collar $X \times [\delta, 1]$ (with $0 < \delta < \min(\varepsilon, 1)$), compactness of $[\delta, 1]$ makes $x \mapsto \sup_{t \in [\delta, 1]} f(x, t)$ and $x \mapsto \inf_{t \in [\delta, 1]} f(x, t)$ continuous on $X$, hence bounded by pseudocompactness of $X$. Thus $f$ is bounded on the entire cone.

*The base of a pseudocompact cone is pseudocompact.* Suppose the cone is pseudocompact and let $f:X\to\mathbb R$ be continuous. Put $g(x,t)=f(x)\max(0,2t-1)$, and let $g$ be zero at the apex. This function is continuous on $X\times(0,1]$. It is zero at all points of height less than $\tfrac12$, so it is also continuous at the apex. Hence $g$ is bounded, and $f(x)=g(x,1)$ is bounded too. $\blacksquare$
