---
name: 'A single choice preserving three local properties'
kind: general
concerns:
  properties: [zero-dimensional, completely-regular]
status: lean
lean: TopologyByExample.EscapingTraces.adapted
---
## Statement

Suppose a nonempty space $X$ has a base of size at most an infinite
cardinal $\kappa$. Suppose every such base admits a
[trace extension with escaping ultrafilters](../families/escaping-trace-extensions/index.md).
There is an adapted extension with a base on $X$ of size at most
$\kappa$, preserving zero-dimensionality, complete regularity
and quasi-developability whenever they hold in $X$.

## Proof

Use the [base suited to all three properties](moore-trace-suitable-base.md),
then assign the traces and ultrafilters to that base.
When $X$ is zero-dimensional, [lift the clopen members](../families/escaping-trace-extensions/results/zero.md).
When $X$ is completely regular, the nested families give
[continuous separation](../families/escaping-trace-extensions/results/interpolation.md).
For quasi-developability apply the
[unique neighbourhood argument](../families/escaping-trace-extensions/results/quasi.md). $\blacksquare$
