---
name: The open extension of a nonempty space is not functionally Hausdorff
kind: transfer
operator: open-extension
clauses:
  - [~result.functionally-hausdorff]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_functionallyHausdorffSpace
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [functionally Hausdorff](../properties/functionally-hausdorff.md).

## Proof

Choose $x \in X$, which is possible since $X$ is nonempty. Every continuous real function $f$ on $X^{\triangledown}$ takes the same value at $x$ and $p$: for $\varepsilon > 0$ the open set $f^{-1}((f(p) - \varepsilon, f(p) + \varepsilon))$ contains $p$, so it is $X^{\triangledown}$ and contains $x$. $\blacksquare$
