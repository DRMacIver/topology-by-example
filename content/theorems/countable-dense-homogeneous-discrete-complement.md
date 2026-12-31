---
name: 'In a countable dense homogeneous space the complement of a countable open dense set is discrete'
kind: general
concerns:
  properties: [countable-dense-homogeneous, discrete]
status: lean
lean: TopologyByExample.CantorUltrafilter.discrete_complement
---
## Statement

In a [countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space, the complement of each countable open dense subset is
[discrete](../properties/discrete.md).

## Proof

Write $D$ for such a subset. Given $x\notin D$, the set
$D\cup\{x\}$ is also countable and dense, so some homeomorphism
takes $D$ onto $D\cup\{x\}$. Thus $D\cup\{x\}$ is open and
isolates $x$ in the complement of $D$. $\blacksquare$
