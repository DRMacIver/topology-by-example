---
name: Nondegenerate stars of pointed copies
kind: transfer
operator: point-star
conditions: [arg1.nonempty]
clauses:
  - [result.nondegenerate]
status: lean
lean: instance
---
## Statement

The [star of pointed copies](../operators/point-star.md) of a nonempty space $X$ has [at least two
points](../properties/nondegenerate.md).

## Proof

The hub is distinct from every point of a branch, and for $p\in X$ the branch of the pair $(0,p)$ is
a nonempty copy of $X$. $\blacksquare$
