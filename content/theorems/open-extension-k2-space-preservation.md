---
name: Open extensions preserve compact generation
kind: transfer
operator: open-extension
clauses: [[~arg1.k2-space, result.k2-space]]
status: lean
lean: TopologyByExample.OpenExtension.generated
---
## Statement

The [open extension](../operators/open-extension.md) of a
[compactly generated space](../properties/k2-space.md) is compactly generated.

## Proof

Suppose $U\subseteq X^{\triangledown}$ has open inverse image under every
continuous map from a compact Hausdorff space. Composing maps into $X$
with its inclusion in the extension shows that $U\cap X$ is open in $X$.

Suppose $p\in U$, where $p$ is the new point. For each $x\in X$ use
the compact Hausdorff space $K=\{0\}\cup\{1/n:n\ge 1\}\subseteq\mathbb R$.
Map $0$ to $p$ and every $1/n$ to $x$. This map is continuous since
the only neighbourhood of $p$ is the whole space. The inverse image of
$U$ is an open neighbourhood of $0$, so it contains some $1/n$,
giving $x\in U$. Thus $U$ contains all of $X$ whenever it contains $p$.
These two conditions give openness. $\blacksquare$
