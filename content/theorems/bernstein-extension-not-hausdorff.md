---
name: Bernstein extensions of spaces with two points are not Hausdorff
kind: transfer
operator: bernstein-extension
conditions: [arg1.nontrivial, arg2.nonempty]
clauses:
  - [~result.t2]
status: lean
lean: TopologyByExample.BernsteinExtension.not_t2Space
---
## Statement

If $X$ has at least two points and $N$ is nonempty, then the [Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ is not [Hausdorff](../properties/t2.md).

## Proof

Let $U$ and $V$ be open sets containing two different points of $X$. Each of them contains all but countably many of the shared
copies of $N$. So both contain some shared copy, and $U\cap V\ne\varnothing$. $\blacksquare$
