---
name: Uniform-height cones and connectedness by embedded arcs
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.t1, result.embedded-arc-connected]
  - [~result.embedded-arc-connected, arg1.t1]
status: lean
lean: TopologyByExample.SatW1.uniformCone_embeddedArcs_connected_iff
lean_proof: "⟨fun h ↦ TopologyByExample.SatW1.uniformCone_embeddedArcs_connected_iff.mpr h, fun h ↦ TopologyByExample.SatW1.uniformCone_embeddedArcs_connected_iff.mp h⟩"
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [connected by embedded arcs](../properties/embedded-arc-connected.md) if and only if $X$ is [T₁](../properties/t1.md).

## Proof

*If $X$ is T₁.* Let $u$ and $w$ be distinct points of $C_u(X)$.

- *One endpoint is the apex.* By reversing the parameter if necessary, suppose $u = v$ and $w = (x, t)$ with $t \in (0, 1]$. Define $\gamma : I \to C_u(X)$ by $\gamma(0) = v$ and $\gamma(s) = (x, s t)$ for $s > 0$. This map is continuous by the uniform-strip condition at $v$, and $z \mapsto h(z) / t$ is a continuous left inverse to $\gamma$ on $C_u(X)$, so $\gamma$ is an embedding.

- *Both endpoints lie on the same spine.* Suppose $u = (x, t_1)$ and $w = (x, t_2)$ with $t_1 \ne t_2$. Define $\gamma(s) = (x, (1 - s) t_1 + s t_2)$. This map is continuous, and $z \mapsto (h(z) - t_1) / (t_2 - t_1)$ is a continuous left inverse on $C_u(X)$, so $\gamma$ is an embedding.

- *The endpoints lie on distinct spines.* Suppose $u = (x_1, t_1)$ and $w = (x_2, t_2)$ with $x_1 \ne x_2$. Define $\gamma : I \to C_u(X)$ by $\gamma(s) = (x_1, (1 - 2s) t_1)$ for $0 \le s < 1/2$, $\gamma(1/2) = v$, and $\gamma(s) = (x_2, (2s - 1) t_2)$ for $1/2 < s \le 1$. Then $\gamma$ is continuous and injective. To show that $\gamma$ is an embedding, fix $s \in I$ and $\varepsilon > 0$. If $s = 1/2$, the open strip $\{z \in C_u(X) : h(z) < \min(2 \varepsilon t_1, 2 \varepsilon t_2)\}$ contains $v$ and its preimage under $\gamma$ lies in $(1/2 - \varepsilon, 1/2 + \varepsilon)$. If $s < 1/2$, let $c = (1 - 2s) t_1$; since $X$ is T₁, the set $X \setminus \{x_2\}$ is open and contains $x_1$, so the open set $V = (X \setminus \{x_2\}) \times \{t \in (0, 1] : |t - c| < 2 \varepsilon t_1\}$ in $C_u(X)$ contains $\gamma(s)$ and satisfies $\gamma^{-1}(V) \subseteq (s - \varepsilon, s + \varepsilon)$. The case $s > 1/2$ is analogous, using $X \setminus \{x_1\}$. Thus $\gamma$ is an embedding.

*If $C_u(X)$ is connected by embedded arcs.* Every space connected by embedded arcs is T₁ (the two endpoints of an embedded arc are separated in its subspace topology), and $X$ embeds into $C_u(X)$ as $X \times \{1\}$, so $X$ is T₁. $\blacksquare$
