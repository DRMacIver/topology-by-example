---
name: Countably many functions have countable joint range
kind: general
concerns: {properties: [functionally-countable]}
status: lean
lean: TopologyByExample.FunctionallyCountable.joint_image
---
## Statement

If $X$ is [functionally countable](../properties/functionally-countable.md) and $f_i\colon X\to\mathbb R$ are continuous for
$i$ in a countable set $I$, there are only countably many tuples
$(f_i(x))_{i\in I}$ for $x\in X$.

## Proof

The tuple map is continuous into the metrizable space $\mathbb R^I$.
Apply the [image theorem](functionally-countable-metrizable-images.md). $\blacksquare$
