---
name: Uniform-height cones are path connected
kind: transfer
operator: uniform-cone
clauses:
- - result.path-connected
lean: instance
status: lean
---
## Statement

Every [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [path connected](../properties/path-connected.md).

## Proof

If $X$ is empty, then $C_u(X) = \{v\}$ consists of the apex alone and is path connected. For any positive-height point $(x, t) \in X \times (0, 1]$, the radial map $\gamma : I \to C_u(X)$ given by $\gamma(0) = v$ and $\gamma(s) = (x, s t)$ for $s \in (0, 1]$ is continuous (on $(0, 1]$ it is continuous into the open cylinder $X \times (0, 1]$, and for any $\varepsilon > 0$ we have $s t < \varepsilon$ whenever $s < \varepsilon / t$, giving continuity at $0$) and joins $v$ to $(x, t)$. Concatenating two such radial paths joins any two points of $C_u(X)$. $\blacksquare$
