---
name: The unique point of a one-point space is a dispersion point
kind: implication
hypotheses: [subsingleton]
conditions: [nonempty]
conclusion: has-dispersion-point
status: lean
lean: instance
---
## Statement

Every nonempty space with [at most one point](../properties/subsingleton.md) has a [dispersion point](../properties/has-dispersion-point.md).

## Proof

Because the space $X$ is nonempty and has at most one point, it consists of a single point $p$. Every one-point space is connected, and $X \setminus \{p\} = \emptyset$ has no subset with more than one point, so $X \setminus \{p\}$ is totally disconnected. Thus $p$ is a dispersion point of $X$. $\blacksquare$

Nonemptiness is necessary: the empty space has at most one point, yet contains no point to serve as a dispersion point.
