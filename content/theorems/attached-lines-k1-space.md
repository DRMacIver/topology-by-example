---
name: 'Attaching lines preserves the $k_1$ property'
kind: transfer
operator: attached-lines
rule: all-implies
property: k1-space
status: lean
lean: TopologyByExample.AttachedLines.preserves_kOne
---
## Statement

If $X$ is a [$k_1$-space](../properties/k1-space.md), so is the space
with [attached lines](../operators/attached-lines.md) $L(X)$.

## Proof

Suppose $A\subseteq L(X)$ meets each compact subspace in a relatively
closed set. For a continuous map $f:Y\to L(X)$ and a compact $K\subseteq Y$,
the set $f^{-1}(A)\cap K$ is closed in $K$. Indeed it is the inverse
image of $A\cap f(K)$ under the restriction $K\to f(K)$.

Apply this to the zero section and each line. Both $X$ and $\mathbb R$
are $k_1$-spaces, so the traces of $A$ on the section and on every line
are closed. These are precisely the tests for closedness in $L(X)$.
$\blacksquare$
