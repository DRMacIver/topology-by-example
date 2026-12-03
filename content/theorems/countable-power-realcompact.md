---
name: Countable powers of realcompact spaces are realcompact
kind: transfer
status: lean
lean: instance
references:
- source: gillman-jerison
  locator: Theorem 8.11
operator: countable-power
rule: all-implies
property: realcompact
---
## Statement

If $X$ is [realcompact](../properties/realcompact.md), then $X^{\mathbb{N}}$ is realcompact.

## Proof

Apply the [product theorem for realcompact spaces](realcompact-products.md) to countably many copies of $X$. $\blacksquare$
