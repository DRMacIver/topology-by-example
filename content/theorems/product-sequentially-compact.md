---
name: A product of two sequentially compact spaces is sequentially compact
kind: transfer
operator: product
rule: all-implies
property: sequentially-compact
status: lean
lean: TopologyByExample.instSeqCompactSpaceProd
---
## Statement

If $X$ and $Y$ are [sequentially compact](../properties/sequentially-compact.md),
then so is $X \times Y$.

## Proof

Let $(x_n, y_n)$ be a sequence in $X \times Y$. Since $X$ is sequentially compact,
some subsequence $(x_{n_k})$ converges to a point $x$. Since $Y$ is sequentially
compact, the sequence $(y_{n_k})$ has a subsequence $(y_{n_{k_j}})$ converging to a
point $y$. Then $(x_{n_{k_j}})$ still converges to $x$, and a sequence in
$X \times Y$ converges to $(x, y)$ when both coordinates converge (a basic
neighbourhood $U \times V$ of $(x, y)$ contains the terms once $U$ contains the
first coordinates and $V$ the second). So $(x_{n_{k_j}}, y_{n_{k_j}})$ converges to
$(x, y)$. $\blacksquare$
