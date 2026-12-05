---
name: Uniform-height cones and first countability
kind: transfer
operator: uniform-cone
rule: iff-all
property: first-countable
status: lean
lean: TopologyByExample.UniformCone.firstCountableTopology_iff
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [first countable](../properties/first-countable.md) if and only if $X$ is first countable.

## Proof

*If $X$ is first countable.* For the apex $v$, the open strips $\{z \in C_u(X) : h(z) < 1/(n + 1)\}$ ($n \in \mathbb{N}$) form a countable neighbourhood base, because every neighbourhood of $v$ contains $\{z \in C_u(X) : h(z) < \varepsilon\}$ for some $\varepsilon > 0$ and $1/(n + 1) < \varepsilon$ for $n$ sufficiently large. For a point $(x, t) \in X \times (0, 1]$, both $X$ and $(0, 1]$ are first countable, so $(x, t)$ has a countable neighbourhood base in the product $X \times (0, 1]$; since $X \times (0, 1]$ is an open subspace of $C_u(X)$, the same family is a countable neighbourhood base at $(x, t)$ in $C_u(X)$.

*If $C_u(X)$ is first countable.* The copy $X \times \{1\}$ at height $1$ is a subspace of $C_u(X)$ homeomorphic to $X$. Intersecting a countable neighbourhood base at $(x, 1)$ in $C_u(X)$ with $X \times \{1\}$ gives a countable neighbourhood base at $x$ in $X$. $\blacksquare$
