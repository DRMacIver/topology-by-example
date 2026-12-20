---
name: Michael’s selection extension theorem on countable regular spaces
kind: general
concerns:
  properties: [countable, regular, t1, first-countable]
status: lean
lean: TopologyByExample.CountableSelection.michael
references:
  - {source: michael-1981-selections, locator: "Theorem 1.1", note: Statement}
---
## Statement

Let $Y$ be a [countable](../properties/countable.md)
[regular](../properties/regular.md) [$T_1$](../properties/t1.md) space,
$X$ [first countable](../properties/first-countable.md), and
$F:Y\to\mathcal P(X)$ a
[lower semicontinuous multifunction](countable-graph-open-projection.md)
with nonempty values. For every closed $E\subseteq Y$, a continuous
selection $p:E\to X$, meaning $p(y)\in F(y)$ for $y\in E$, extends
to a continuous selection on $Y$.

## Proof

The space $Y$ has a clopen base. Indeed it is regular Lindelöf and
hence normal. Separate a point from a closed set by a continuous
function into $[0,1]$, then cut at a level outside the countable range.
In the [relative selection theorem](countable-selection-extension.md)
take a countable local base at $x$ and take $V=Y$. $\blacksquare$
