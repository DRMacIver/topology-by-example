---
name: The Kolmogorov quotient of a countable dense homogeneous space is countable dense homogeneous
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.countable-dense-homogeneous, result.countable-dense-homogeneous]
status: lean
lean: TopologyByExample.QuotientHomogeneity.countable_dense
---
## Statement

If $X$ is [countable dense homogeneous](../properties/countable-dense-homogeneous.md),
then its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is countable dense homogeneous.

## Proof

Choose a section $s$ of the projection $q$ and let $D,E$ be countable
dense sets in the quotient. Their images under $s$ are countable and
dense in $X$. Indeed each nonempty open $U$ in $X$ is a union of
classes, and its image is open. Both $D$ and $E$ meet $q[U]$, and
the chosen representatives of these classes lie in $U$.

Take a homeomorphism of $X$ carrying $s[D]$ onto $s[E]$.
Its [descent](kolmogorov-quotient-homogeneous.md) carries $D$ onto $E$. $\blacksquare$
