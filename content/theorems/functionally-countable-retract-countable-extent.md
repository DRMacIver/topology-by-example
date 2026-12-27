---
name: Countable extent from two sections
kind: general
concerns: {properties: [functionally-countable, countable-extent]}
status: lean
lean: TopologyByExample.FunctionallyCountable.countableExtent_retract
---
## Statement

Let $p\colon E\to X$ be a continuous surjection with a continuous section
$i$ such that $E\setminus i[X]$ consists of isolated points. Suppose $p$ also
has a section $s$ with every $s(x)$ both closed and isolated.
If $E$ is [functionally countable](../properties/functionally-countable.md), then $E$ has [countable extent](../properties/countable-extent.md).

## Proof

By the [section through closed isolated points](functionally-countable-section-isolated-points.md),
$X$ has countable extent. Let $D$ be closed and discrete in $E$. Its trace on
$i[X]$ is countable since $i$ is an embedding. The remaining part
$D\setminus i[X]$ is closed, as every subset of $D$ is closed in $D$ and
therefore in $E$. It consists of isolated points, so is
[also countable](functionally-countable-isolated-closed.md). $\blacksquare$
