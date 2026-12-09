---
name: Uniform-height cone preserves pseudocompactness
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.pseudocompact, result.pseudocompact]
status: lean
lean: TopologyByExample.uniformCone_pseudocompactSpace
---
## Statement

If $X$ is [pseudocompact](../properties/pseudocompact.md), then so is its uniform-height cone.

## Proof

Let $f$ be a continuous real-valued function on the uniform-height cone over $X$. By continuity at the apex, there exists $\varepsilon > 0$ such that $|f(z) - f(\text{apex})| < 1$ whenever the height of $z$ is less than $\varepsilon$. On the complementary closed collar $X \times [\delta, 1]$ (with $0 < \delta < \min(\varepsilon, 1)$), compactness of $[\delta, 1]$ makes $x \mapsto \sup_{t \in [\delta, 1]} f(x, t)$ and $x \mapsto \inf_{t \in [\delta, 1]} f(x, t)$ continuous on $X$, hence bounded by pseudocompactness of $X$. Thus $f$ is bounded on the entire cone. $\blacksquare$
