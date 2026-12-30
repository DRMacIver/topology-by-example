---
name: A countable power is $\alpha_1$ if a first countable refinement agrees with the space on compact sets
kind: general
concerns: {properties: [alpha-1, compact, first-countable]}
status: lean
lean: TopologyByExample.Alpha.one_power_of_compact_tests
---
## Statement

Suppose $Y$ is [first countable](../properties/first-countable.md) and $f:Y\to X$ is a continuous bijection whose inverse is continuous on each [compact](../properties/compact.md) subset of $X$. Then the [countable power](../operators/countable-power.md) of $X$ has the [$\alpha_1$ property](../properties/alpha-1.md).

## Proof

The coordinatewise map $f^{\mathbb N}$ is a continuous bijection. For each compact $K\subseteq X^{\mathbb N}$ every coordinate projection of $K$ is compact. The inverse on $K$ is therefore continuous in each coordinate, hence continuous. Since $Y^{\mathbb N}$ is first countable it has $\alpha_1$. Apply the [compact test for $\alpha_1$](compact-tests-alpha-one.md). $\blacksquare$
