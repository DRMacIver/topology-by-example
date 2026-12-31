---
name: 'Separable countably compact groups of countable tightness are second countable when $\mathfrak t>\aleph_1$'
kind: implication
hypotheses: [admits-topological-group-structure, countably-compact, countable-tightness, separable]
conclusion: second-countable
axioms: ['~tower-number-aleph-one']
status: lean
lean: TopologyByExample.Alpha.LargeTower.separable
lean_proof: >-
  (@TopologyByExample.Alpha.LargeTower.separable X t h1 h2 h3 h4 (TopologyByExample.Alpha.LargeTower.large_p a1)).2
---
## Statement

Suppose the [tower number](../axioms/tower-number-aleph-one.md)
exceeds $\aleph_1$. Every [countably compact](../properties/countably-compact.md)
[topological group](../properties/admits-topological-group-structure.md)
of [countable tightness](../properties/countable-tightness.md) that is
[separable](../properties/separable.md) is
[second countable](../properties/second-countable.md).

## Proof

Since the tower number exceeds $\aleph_1$, so does the
[pseudo-intersection number](pseudo-intersection-and-tower-at-aleph-one.md).
For Hausdorff groups take a
[dyadic compactification](countably-compact-group-dyadic-compactification.md).
Our hypotheses [force the group to be the whole compactification
and force metrizability](large-tower-countably-compact-dense-dyadic.md).
A compact metrizable space is second countable.

In general take the Kolmogorov quotient. It is again a
[topological group](kolmogorov-quotient-admits-topological-group-structure.md),
hence Hausdorff since it is $T_0$. It remains
[separable](kolmogorov-quotient-separable.md) and
[countably compact](kolmogorov-quotient-countably-compact.md) with
[countable tightness](kolmogorov-quotient-countable-tightness.md).
The result now follows since
[second countability lifts](kolmogorov-quotient-second-countable.md)
to the original space. $\blacksquare$
