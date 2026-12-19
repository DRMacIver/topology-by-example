---
name: Strongly Choquet Rothberger R₁ spaces have scattered Kolmogorov quotient
kind: general
concerns:
  properties: [r1, strongly-choquet, rothberger, scattered]
status: lean
lean: TopologyByExample.StronglyChoquetSpace.scattered_quotient_of_rothberger
---
## Statement

If $X$ is [R₁](../properties/r1.md), [strongly Choquet](../properties/strongly-choquet.md)
and [Rothberger](../properties/rothberger.md), its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is [scattered](../properties/scattered.md).

## Proof

In a nonempty closed set take a
[nonempty relatively open part](choquet-relative-selection-region.md)
$B$ such that each open cover of $X$ has a member whose closure
contains $B$. There is a point $p$ with $B\subseteq\overline U$
for every open neighbourhood $U$ of $p$. Otherwise at each point
choose a neighbourhood violating this condition, giving an open
cover contradicting the choice of $B$.

If some point of $B$ and $p$ were distinguishable, the R₁ axiom
would give them disjoint open neighbourhoods. The closure of the
one at $p$ would miss that point. Thus all points of $B$ have the
same open neighbourhoods as $p$. Apply the
[quotient criterion](scattered-kolmogorov-quotient.md). $\blacksquare$
