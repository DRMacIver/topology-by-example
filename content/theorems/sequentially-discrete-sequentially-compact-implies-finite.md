---
name: 'Sequentially discrete, sequentially compact spaces are finite'
kind: implication
hypotheses: [sequentially-discrete, sequentially-compact]
conclusion: finite
status: lean
lean: TopologyByExample.SequentiallyDiscreteSpace.finite
cross_ids:
  pi-base: [T000188]
---
## Statement

Every [sequentially discrete](../properties/sequentially-discrete.md),
[sequentially compact](../properties/sequentially-compact.md) space is
[finite](../properties/finite.md).

## Proof

Let $X$ be such a space and suppose, for a contradiction, that $X$ is infinite.
Then there is a sequence $(x_n)$ of pairwise distinct points of $X$. Since $X$ is
sequentially compact, some subsequence $(x_{n_k})$ converges to a point $a$. Since
$X$ is sequentially discrete, $x_{n_k} = a$ for all $k \ge N$, for some $N$. Then
$x_{n_N} = x_{n_{N+1}}$ with $n_N < n_{N+1}$, contrary to the points being pairwise
distinct. $\blacksquare$
