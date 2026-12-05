---
name: A product of two locally compact spaces is locally compact
kind: transfer
operator: product
rule: all-implies
property: locally-compact
axioms: []
status: lean
lean: instance
references:
  - {source: engelking, locator: "Theorem 3.3.13"}
---
## Statement

If $X$ and $Y$ are [locally compact](../properties/locally-compact.md), then so
is $X \times Y$.

## Proof

Let $(x, y) \in X \times Y$ and let $W$ be a neighbourhood of $(x, y)$. Choose
neighbourhoods $U$ of $x$ in $X$ and $V$ of $y$ in $Y$ with
$U \times V \subseteq W$. Because $X$ and $Y$ are locally compact, there exist
compact neighbourhoods $K \subseteq U$ of $x$ and $L \subseteq V$ of $y$. Then
$K \times L$ is a compact neighbourhood of $(x, y)$ contained in $W$.
$\blacksquare$
