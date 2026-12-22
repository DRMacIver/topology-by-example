---
name: Co-countable extensions of spaces with two points
kind: transfer
operator: cocountable-extension
conditions: [arg1.nontrivial, arg2.nonempty]
clauses:
  - [~result.t2]
status: lean
lean: TopologyByExample.CocountableExtension.not_t2Space
---
## Statement

If $X$ has at least two points and $N$ is nonempty, then the [co-countable
extension](../operators/cocountable-extension.md) $C(X,N)$ is not [Hausdorff](../properties/t2.md).

## Proof

Let $x\ne y$ in $X$, and let $U$ and $V$ be open sets of $C(X,N)$ with $x\in U$ and $y\in V$. Each of them contains
all but countably many of the uncountably many free copies of $N$. So $U\cap V$ contains a copy. $\blacksquare$
