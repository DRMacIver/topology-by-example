---
name: The product of a space that is not perfectly normal with a space with a nontrivial convergent sequence is not completely normal
kind: general
status: lean
lean: TopologyByExample.not_completelyNormalSpace_prod
concerns:
  properties: [completely-normal, perfectly-normal, t1]
  operators: [product]
---
## Statement

Let $X$ be a space that is not [perfectly normal](../properties/perfectly-normal.md),
and let $Y$ be a [T₁](../properties/t1.md) space with a sequence $(y_n)$ converging
to a point $y_0$ with $y_n \ne y_0$ for every $n$. Then $X \times Y$ is not
[completely normal](../properties/completely-normal.md).

## Proof

Suppose that $X \times Y$ is completely normal. The space $Y$ is nonempty, since it
contains $y_0$, and $x \mapsto (x, y_0)$ is an
[embedding of $X$ in $X \times Y$](first-factor-embeds-in-product.md). So $X$ is
completely normal, by the theorem that
[subspaces of completely normal spaces are completely normal](subspace-completely-normal.md),
and therefore [normal](completely-normal-implies-normal.md). By
[Katětov's theorem](katetov-theorem.md), every closed subset of $X$ is the
intersection of countably many open sets. So $X$ is perfectly normal, by the
theorem that
[a space is perfectly normal iff it is normal and its closed sets are $G_\delta$ sets](perfectly-normal-iff-normal-closed-g-delta.md),
a contradiction. $\blacksquare$
