---
name: Uniform cones with lexicographic height preserve total path disconnectedness
kind: transfer
operator: pathless-cone
rule: all-implies
property: totally-path-disconnected
lean: instance
status: lean
---
## Statement

If $X$ is [totally path disconnected](../properties/totally-path-disconnected.md),
then the [uniform cone with lexicographic height](../operators/pathless-cone.md)
over $X$ is totally path disconnected.

## Proof

Let $\gamma : I \to C_K(X)$ be a continuous path. Composing $\gamma$ with the
continuous height function $h : C_K(X) \to K$ gives a continuous path
$h \circ \gamma : I \to K$. Because $K$ is
[totally path disconnected](../spaces/lexicographic-hilbert-cube/totally-path-disconnected.md),
$h \circ \gamma$ is constant, say with value $t \in K$.

If $t = 0_K$, then $\gamma(s) = v$ for all $s \in I$, so $\gamma$ is constant.
If $t > 0_K$, then $\gamma$ takes values in the copy $X \times \{t\}$ inside the
open cylinder $X \times (K \setminus \{0_K\})$. This copy is homeomorphic to $X$,
which is totally path disconnected, so $\gamma$ is again constant. $\blacksquare$
