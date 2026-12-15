---
name: A space that is functionally Hausdorff and an F-space is sequentially discrete
kind: implication
hypotheses:
- functionally-hausdorff
- f-space
conclusion: sequentially-discrete
status: lean
lean: TopologyByExample.ForbiddenTriples.f1_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f1_1 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is functionally Hausdorff](../properties/functionally-hausdorff.md) and [is an F-space](../properties/f-space.md), then $X$ [is sequentially discrete](../properties/sequentially-discrete.md).

## Proof

Suppose some sequence converges to $x$ without being eventually equal
to $x$. Pass to a subsequence $(x_n)$ with $x_n \ne x$ for every $n$.
For each $n$ choose a continuous $f_n : X \to [0,1]$ with $f_n(x)=0$
and $f_n(x_n)=1$. The series
$$
f = \sum_{n=0}^\infty 2^{-n-1} f_n
$$
converges uniformly, so $f$ is continuous. Thus $f(x_n) \to f(x)=0$,
while $f(x_n) \ge 2^{-n-1} > 0$.

Choose a subsequence $(x_{n_j})$ such that $t_j=f(x_{n_j})$ satisfies
$t_{j+1}<t_j/3$. The intervals $(t_j/2, 3t_j/2)$ are pairwise disjoint.
Let $U$ be the union of the intervals with even $j$ and $V$ the union
of those with odd $j$. Both are cozero sets in $\mathbb{R}$, witnessed
by the continuous distance functions to their respective complements.
Composing these functions with $f$ shows that $f^{-1}(U)$ and
$f^{-1}(V)$ are disjoint cozero sets in $X$. Each contains a subsequence
converging to $x$, so both closures contain $x$, contrary to the
F-space property. $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is an F-space and is functionally Hausdorff.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is an F-space and is not sequentially discrete.
* [The circle](../spaces/circle/index.md) is functionally Hausdorff and is not sequentially discrete.
