---
name: A product of two discrete spaces is discrete
kind: transfer
operator: product
rule: all-implies
property: discrete
status: lean
lean: instance
---
## Statement

If $X$ and $Y$ are [discrete](../properties/discrete.md), then so is $X \times Y$.

## Proof

Every singleton $\{(x, y)\} = \{x\} \times \{y\}$ is an open box. So every subset of $X \times Y$, a union of singletons, is open. $\blacksquare$
