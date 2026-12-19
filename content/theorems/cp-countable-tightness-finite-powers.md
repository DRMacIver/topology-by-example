---
name: The Arhangel’skii–Pytkeev theorem on countable tightness
kind: general
concerns:
  properties: [countable-tightness, completely-regular, omega-lindelof, lindelof]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.countablyTight_iff_lindelof_fin
references:
  - {source: sakai-2003-function-spaces, locator: 'Theorem 1, p. 44', note: 'statement for Tychonoff spaces'}
---
## Statement

For a [completely regular](../properties/completely-regular.md) space $X$,
the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,\mathbb R)$ has [countable tightness](../properties/countable-tightness.md)
if and only if every finite power of $X$ is [Lindelöf](../properties/lindelof.md).

## Proof

*From finite powers to countable tightness.* The hypothesis on the powers
[makes $X$ $\omega$-Lindelöf](omega-lindelof-finite-powers.md).
Since $\mathbb R$ is metrizable, [countable tightness follows](pointwise-function-space-countable-tightness.md).

*From countable tightness to finite powers.* The real line is Hausdorff and
contains a path from $0$ to $1$. Hence countable tightness
[gives $\omega$-Lindelöfness of $X$](pointwise-function-space-reflects-omega-lindelof.md),
so [all the finite powers are Lindelöf](omega-lindelof-finite-powers.md).
$\blacksquare$
