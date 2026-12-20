---
name: Torsion in sums with finitely many clopen sets
kind: general
concerns: {properties: [torsion-homeomorphism-group], operators: [sum]}
status: lean
lean: TopologyByExample.IndependentProjection.torsionHomeomorphismGroup_sum_iff
---
## Statement

Suppose that $X$ and $Y$ each have only finitely many clopen subsets.
Then the [sum](../operators/sum.md) $X\sqcup Y$ has a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
if and only if both $X$ and $Y$ do.

## Proof

Let $h$ be a self-homeomorphism of the sum. Each of
$X,h^{-1}(X),h^{-2}(X),\ldots$ is determined by a pair of clopen
subsets of the summands. Only finitely many such pairs exist, so
$h^{-i}(X)=h^{-j}(X)$ for some $i<j$. Applying $h^j$ gives
$h^{j-i}(X)=X$. The result now follows from the
[return criterion](sum-torsion-returns.md). $\blacksquare$
