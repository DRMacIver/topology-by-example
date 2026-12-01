---
name: Iterating fractional compression of a metric
kind: general
status: lean
lean: TopologyByExample.BookIllustrations.iterated_metrics
references:
  - {source: steen-seebach-2e, locator: 'Example 134, item 4, p. 151'}
---
## Statement

Let $(X,d)$ be a metric space, and define $d_0=d$ and
$d_{n+1}=d_n/(1+d_n)$ pointwise. Each $d_n$ is a metric inducing the original
topology, with the exact formula
$$d_n(x,y)=\frac{d(x,y)}{1+n\,d(x,y)}.$$
Every positive iterate has all distances less than one.

## Proof

[Fractional compression](fractional-bounded-metric.md) preserves the topology
and gives a metric with distances less than one. Repeated application proves
these assertions for every iterate. The displayed formula follows by
induction, substituting the formula for $d_n$ into $d_n/(1+d_n)$ and
simplifying. $\blacksquare$
