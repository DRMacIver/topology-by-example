---
name: Spaces with unique sequential limits are T₁
kind: implication
hypotheses: [unique-sequential-limits]
conclusion: t1
status: lean
lean: TopologyByExample.t1Space_of_uniqueSequentialLimitsSpace
---
## Statement

Every space with [unique sequential limits](../properties/unique-sequential-limits.md)
is [T₁](../properties/t1.md).

## Proof

Let $X$ have unique sequential limits, and let $x \in X$. To show that $\{x\}$ is
closed, suppose $y \in \overline{\{x\}}$. Then every neighbourhood of $y$ contains
$x$, so the constant sequence $(x, x, \dots)$ converges to $y$ as well as to $x$.
By uniqueness of sequential limits, $y = x$. Thus $\overline{\{x\}} = \{x\}$.
$\blacksquare$
